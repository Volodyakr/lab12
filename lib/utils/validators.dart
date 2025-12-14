class Validators {
  static String? requiredField(String? value) {
    if (value == null || value.isEmpty) return "Поле обов’язкове";
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) return "Поле обов’язкове";
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) return "Некоректний email";
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return "Поле обов’язкове";
    if (value.length < 7) return "Пароль має бути ≥ 7 символів";
    return null;
  }
}