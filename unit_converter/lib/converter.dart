/// converter.dart
/// Provides conversion functions between metric and imperial units.

class UnitConverter {
  /// Convert miles to kilometers.
  static double milesToKilometers(double miles) => miles * 1.60934;

  /// Convert kilometers to miles.
  static double kilometersToMiles(double km) => km / 1.60934;

  /// Convert kilograms to pounds.
  static double kilogramsToPounds(double kg) => kg * 2.20462;

  /// Convert pounds to kilograms.
  static double poundsToKilograms(double lbs) => lbs / 2.20462;

  /// Convert meters to feet.
  static double metersToFeet(double meters) => meters * 3.28084;

  /// Convert feet to meters.
  static double feetToMeters(double feet) => feet / 3.28084;
}
