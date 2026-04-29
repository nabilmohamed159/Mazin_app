
// أسماء الخطوط
class AppFonts {
  static const String handjet = 'Handjet';
  static const String lemonada = 'Lemonada';
  static const String readexPro = 'ReadexPro';
  static const String reemKufi = 'ReemKufi';
  static const String gulzar = 'Gulzar';
}

// 
class StorageKeys {
  static const String isDarkMode = 'isDarkMode';
  static const String userData = 'user_data';
  static const String installments = 'installments';
}

// رسائل التحقق
class ValidationMessages {
  static const String required = 'هذا الحقل مطلوب';
  static const String invalidEmail = 'البريد الإلكتروني غير صحيح';
  static const String invalidNumber = 'يرجى إدخال رقم صحيح';
  static const String minCharacters = 'يجب أن يكون 3 أحرف على الأقل';
}

// دوال مساعدة للتحقق
class Validators {
  static String? required(String? value, [String? message]) {
    if (value == null || value.trim().isEmpty) {
      return message ?? ValidationMessages.required;
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return ValidationMessages.required;
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return ValidationMessages.invalidEmail;
    return null;
  }

  static String? number(String? value) {
    if (value == null || value.trim().isEmpty) return ValidationMessages.required;
    if (double.tryParse(value) == null) return ValidationMessages.invalidNumber;
    return null;
  }

  static String? minLength(String? value, int min) {
    if (value == null || value.trim().isEmpty) return ValidationMessages.required;
    if (value.length < min) return '${ValidationMessages.minCharacters} ($min)';
    return null;
  }
}


