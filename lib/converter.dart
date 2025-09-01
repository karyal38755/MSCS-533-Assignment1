/// converter.dart
/// Provides conversion functions between metric and imperial units.
/// Separation of concerns: logic is kept separate from UI for clarity.

class UnitConverter {
  /// Convert miles to kilometers.
  static double milesToKilometers(double miles) {
    return miles * 1.60934;
  }

  /// Convert kilometers to miles.
  static double kilometersToMiles(double km) {
    return km / 1.60934;
  }

  /// Convert kilograms to pounds.
  static double kilogramsToPounds(double kg) {
    return kg * 2.20462;
  }

  /// Convert pounds to kilograms.
  static double poundsToKilograms(double lbs) {
    return lbs / 2.20462;
  }
}
