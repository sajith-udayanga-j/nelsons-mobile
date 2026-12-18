/// Utility helpers for rounding currency amounts to 2 decimal places.
double round2(double value) {
  if (!value.isFinite) return 0.0;
  final rounded = double.parse(value.toStringAsFixed(2));
  return rounded == 0.0 ? 0.0 : rounded;
}

double? round2Nullable(double? value) {
  if (value == null) return null;
  return round2(value);
}
