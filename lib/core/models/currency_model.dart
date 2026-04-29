class Currency {
  final String arabicName;
  final String code;
  final String fullName;
  final double usdRate; // السعر مقابل الدولار الأمريكي

  const Currency({
    required this.arabicName,
    required this.code,
    required this.fullName,
    required this.usdRate,
  });

  Currency copyWith({
    String? arabicName,
    String? code,
    String? fullName,
    double? usdRate,
  }) {
    return Currency(
      arabicName: arabicName ?? this.arabicName,
      code: code ?? this.code,
      fullName: fullName ?? this.fullName,
      usdRate: usdRate ?? this.usdRate,
    );
  }

  @override
  String toString() => fullName;
}

class CurrencyData {
  static const List<Currency> allCurrencies = [
    Currency(arabicName: 'مصر', code: 'EGP', fullName: 'Egypt (EGP)', usdRate: 48.44),
    Currency(arabicName: 'السعودية', code: 'SAR', fullName: 'Saudi Arabia (SAR)', usdRate: 3.75),
    Currency(arabicName: 'الامارات', code: 'AED', fullName: 'UAE (AED)', usdRate: 3.67),
    Currency(arabicName: 'البحرين', code: 'BHD', fullName: 'Bahrain (BHD)', usdRate: 0.377),
    Currency(arabicName: 'الكويت', code: 'KWD', fullName: 'Kuwait (KWD)', usdRate: 0.31),
    Currency(arabicName: 'قطر', code: 'QAR', fullName: 'Qatar (QAR)', usdRate: 3.65),
    Currency(arabicName: 'تونس', code: 'TND', fullName: 'Tunisia (TND)', usdRate: 3.04),
    Currency(arabicName: 'سوريا', code: 'SYP', fullName: 'Syria (SYP)', usdRate: 14750.00),
    Currency(arabicName: 'الجزائر', code: 'DZD', fullName: 'Algeria (DZD)', usdRate: 132.50),
    Currency(arabicName: 'فلسطين', code: 'ILS', fullName: 'Palestine (ILS)', usdRate: 3.65),
    Currency(arabicName: 'عُمان', code: 'OMR', fullName: 'Oman (OMR)', usdRate: 0.39),
    Currency(arabicName: 'السودان', code: 'SDG', fullName: 'Sudan (SDG)', usdRate: 601.50),
    Currency(arabicName: 'لبنان', code: 'LBP', fullName: 'Lebanon (LBP)', usdRate: 89500.00),
    Currency(arabicName: 'ليبيا', code: 'LYD', fullName: 'Libya (LYD)', usdRate: 4.76),
    Currency(arabicName: 'موريتانيا', code: 'MRU', fullName: 'Mauritania (MRU)', usdRate: 39.73),
    Currency(arabicName: 'العراق', code: 'IQD', fullName: 'Iraq (IQD)', usdRate: 1310.00),
    Currency(arabicName: 'الاردن', code: 'JOD', fullName: 'Jordan (JOD)', usdRate: 0.71),
    Currency(arabicName: 'الصومال', code: 'SOS', fullName: 'Somalia (SOS)', usdRate: 571.00),
    Currency(arabicName: 'جيبوتى', code: 'DJF', fullName: 'Djibouti (DJF)', usdRate: 177.94),
    Currency(arabicName: 'جزر القمر', code: 'KMF', fullName: 'Comoros (KMF)', usdRate: 443.55),
    Currency(arabicName: 'المغرب', code: 'MAD', fullName: 'Morocco (MAD)', usdRate: 9.72),
    Currency(arabicName: 'ألمانيا', code: 'EUR', fullName: 'Germany (EUR)', usdRate: 0.89),
    Currency(arabicName: 'اليابان', code: 'JPY', fullName: 'Japan (JPY)', usdRate: 143.28),
    Currency(arabicName: 'بريطانيا', code: 'GBP', fullName: 'England (GBP)', usdRate: 1.4847),
    Currency(arabicName: 'سويسرا', code: 'CHF', fullName: 'Switzerland (CHF)', usdRate: 0.8435),
    Currency(arabicName: 'أستراليا', code: 'AUD', fullName: 'Australia (AUD)', usdRate: 1.48),
  ];

  static Currency? findByCode(String code) {
    return allCurrencies.firstWhere((c) => c.code == code, orElse: () => allCurrencies.first);
  }
}