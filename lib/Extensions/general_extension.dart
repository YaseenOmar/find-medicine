extension GeneralExtension on String? {
  num toNum() {
    if (this == null) return 0;
    return num.tryParse(this!) ?? 0;
  }

  String appCurrency() {
    String currency = 'OMR';
    String value = toNum().toStringAsFixed(2);
    return '$value $currency';
  }
}
