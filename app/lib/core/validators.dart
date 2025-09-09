class Validators {
  static String? required(String? v, {String field = 'This field'}) {
    if (v == null || v.trim().isEmpty) return '$field is required';
    return null;
  }

  static String? email(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    final ok = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$').hasMatch(v);
    return ok ? null : 'Enter a valid email';
  }

  static String? minChars(String? v, int n) {
    if (v == null || v.length < n) return 'Minimum $n characters';
    return null;
  }
}
