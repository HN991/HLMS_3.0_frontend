class AppNumberFormats {
  static String numberFormatMBTQ(int value) {
    if (value >= 1000000000000000) {
      return '${(value / 1000000000000000).toStringAsFixed(2)}q'; // If value is in quadrillions (q)
    } else if (value >= 1000000000000) {
      return '${(value / 1000000000000).toStringAsFixed(2)}t'; // If value is in trillions (t)
    } else if (value >= 1000000000) {
      return '${(value / 1000000000).toStringAsFixed(2)}b'; // If value is in billions (b)
    } else if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(2)}m'; // If value is in millions (m)
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(2)}k'; // Thousands (k)
    } else {
      return value.toString();
    }
  }
}
