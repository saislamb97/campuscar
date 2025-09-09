class AppUser {
  final String id;
  final String email;
  final String displayName;
  final String photoURL;
  final List<String> roles;

  AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.photoURL,
    required this.roles,
  });

  factory AppUser.fromMap(String id, Map<String, dynamic> m) => AppUser(
        id: id,
        email: (m['email'] ?? '') as String,
        displayName: (m['displayName'] ?? '') as String,
        photoURL: (m['photoURL'] ?? '') as String,
        roles: (m['roles'] as List?)?.map((e) => e.toString()).toList() ?? const [],
      );

  Map<String, dynamic> toMap() => {
        'email': email,
        'displayName': displayName,
        'photoURL': photoURL,
        'roles': roles,
      };

  bool get isAdmin => roles.contains('admin');
}
