/// converters.dart
/// ---------------
/// This file contains pure functions that convert between
/// imperial and metric units. Keeping this logic separate
/// from the UI makes the app easier to test and maintain.

/// Converts miles (imperial) to kilometers (metric).
double milesToKilometers(double miles) {
  return miles * 1.60934;
}

/// Converts kilometers (metric) to miles (imperial).
double kilometersToMiles(double kilometers) {
  return kilometers / 1.60934;
}

/// Converts pounds (imperial) to kilograms (metric).
double poundsToKilograms(double pounds) {
  return pounds * 0.45359237;
}

/// Converts kilograms (metric) to pounds (imperial).
double kilogramsToPounds(double kilograms) {
  return kilograms / 0.45359237;
}
