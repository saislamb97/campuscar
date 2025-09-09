// Gen2 imports
const { setGlobalOptions } = require("firebase-functions/v2");
const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { onDocumentWritten } = require("firebase-functions/v2/firestore");

// Gen1 (v1) import ONLY for Auth trigger
const functionsV1 = require("firebase-functions/v1");

const admin = require("firebase-admin");
admin.initializeApp();
const db = admin.firestore();

// Global options apply to Gen2 functions only
setGlobalOptions({
  region: "us-central1",
  cpu: 1,
  memoryMiB: 256,
  timeoutSeconds: 60,
});

const nowTs = () => admin.firestore.FieldValue.serverTimestamp();
const isIso = (s) => typeof s === "string" && /^\d{4}-\d{2}-\d{2}T/.test(s);

/** 1) Auth user bootstrap (Gen1) */
exports.onAuthCreate = functionsV1.auth.user().onCreate(async (user) => {
  const profile = {
    displayName: user.displayName || "",
    email: user.email || "",
    phone: user.phoneNumber || "",
    photoURL: user.photoURL || "",
    roles: ["user"],
    createdAt: nowTs(),
    updatedAt: nowTs(),
  };
  await db.doc(`users/${user.uid}`).set(profile, { merge: true });
});

/** 2) Register device token (Gen2) */
exports.registerDeviceToken = onCall(async (req) => {
  const auth = req.auth;
  if (!auth) throw new HttpsError("unauthenticated", "Sign in required.");
  const { token, platform } = req.data || {};
  if (!token) throw new HttpsError("invalid-argument", "token required");

  await db.doc(`users/${auth.uid}`).set({
    tokens: admin.firestore.FieldValue.arrayUnion({
      token,
      platform: platform || "unknown",
      addedAt: new Date().toISOString(),
    }),
    updatedAt: nowTs(),
  }, { merge: true });

  return { ok: true };
});

/** 3) Update profile (Gen2) */
exports.updateProfile = onCall(async (req) => {
  const auth = req.auth;
  if (!auth) throw new HttpsError("unauthenticated", "Sign in required.");
  const { displayName, photoURL } = req.data || {};
  await db.doc(`users/${auth.uid}`).set({
    displayName: displayName ?? "",
    photoURL: photoURL ?? "",
    updatedAt: nowTs(),
  }, { merge: true });
  return { ok: true };
});

/** 4) Create booking (Gen2) — single-inequality overlap check */
exports.createBooking = onCall(async (req) => {
  const auth = req.auth;
  if (!auth) throw new HttpsError("unauthenticated", "Sign in required.");

  const { carId, startIso, endIso, idempotencyKey } = req.data || {};
  if (!carId || !isIso(startIso) || !isIso(endIso)) {
    throw new HttpsError("invalid-argument", "carId, startIso, endIso required (ISO 8601).");
  }
  const start = new Date(startIso);
  const end = new Date(endIso);
  if (!(start < end)) throw new HttpsError("invalid-argument", "start must be before end.");

  const uid = auth.uid;
  const idemRef = db.doc(`users/${uid}/idem/${idempotencyKey || `${carId}-${startIso}-${endIso}`}`);
  const carRef = db.doc(`cars/${carId}`);
  const bookingsRef = db.collection("bookings");

  return db.runTransaction(async (tx) => {
    // Idempotency
    const idemSnap = await tx.get(idemRef);
    if (idemSnap.exists) return { already: true, bookingId: idemSnap.data().bookingId };

    // Car must exist & be active
    const carSnap = await tx.get(carRef);
    if (!carSnap.exists || carSnap.data().status === "inactive") {
      throw new HttpsError("failed-precondition", "Car not available.");
    }

    // Overlap: one inequality (start < endIso), filter end in-memory
    const overlapSnap = await tx.get(
      bookingsRef
        .where("carId", "==", carId)
        .where("status", "in", ["pending", "confirmed"])
        .where("start", "<", endIso)     // single range field
        .orderBy("start", "asc")
        .limit(50)
    );
    const overlaps = overlapSnap.docs.some((d) => {
      const b = d.data();
      return b.end && new Date(b.end) > start; // overlap if existing end > new start
    });
    if (overlaps) throw new HttpsError("already-exists", "Time slot already booked.");

    // Create booking
    const bookingRef = bookingsRef.doc();
    tx.set(bookingRef, {
      userId: uid,
      carId,
      start: startIso,
      end: endIso,
      status: "pending",
      createdAt: nowTs(),
      updatedAt: nowTs(),
      source: "cloud_functions_v2",
    });
    tx.set(idemRef, { bookingId: bookingRef.id, createdAt: nowTs() });

    return { ok: true, bookingId: bookingRef.id };
  });
});

/** 5) Cancel booking (Gen2) */
exports.cancelBooking = onCall(async (req) => {
  const auth = req.auth;
  if (!auth) throw new HttpsError("unauthenticated", "Sign in required.");
  const { bookingId } = req.data || {};
  if (!bookingId) throw new HttpsError("invalid-argument", "bookingId required");

  const ref = db.doc(`bookings/${bookingId}`);
  return db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    if (!snap.exists) throw new HttpsError("not-found", "Booking not found.");

    const b = snap.data();
    const roles = (await db.doc(`users/${auth.uid}`).get()).data()?.roles || [];
    const isOwner = b.userId === auth.uid;
    const admin = roles.includes("admin");
    if (!isOwner && !admin) throw new HttpsError("permission-denied", "Not allowed.");

    if (b.status !== "canceled") {
      tx.update(ref, { status: "canceled", updatedAt: nowTs() });
    }
    return { ok: true };
  });
});

/** 6) Notify on booking status changes (Gen2) */
exports.onBookingWrite = onDocumentWritten("bookings/{id}", async (event) => {
  const after = event.data.after?.data();
  const before = event.data.before?.data();
  if (!after) return;

  if (!before || before.status !== after.status) {
    const userSnap = await db.doc(`users/${after.userId}`).get();
    const tokens = (userSnap.data()?.tokens || []).map((t) => t.token).filter(Boolean);
    if (tokens.length) {
      const title = `Booking ${after.status}`;
      const body = `Car ${after.carId} · ${after.start} → ${after.end}`;
      await admin.messaging().sendEachForMulticast({ notification: { title, body }, tokens });
    }
  }
});
