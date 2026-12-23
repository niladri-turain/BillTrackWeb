import 'package:flutter/widgets.dart';

/// Responsive sizes for the whole app.
///
/// Every size is a percentage of the window's shorter side, clamped between
/// a min and max. So when the window shrinks, text, buttons and spacing shrink
/// too, but never below a readable minimum.
///
/// Usage (one line, no LayoutBuilder needed):
/// ```dart
/// final sz = AppSizes.of(context);
/// Text('Hi', style: TextStyle(fontSize: sz.body));
/// SizedBox(height: sz.buttonHeight);
/// ```
class AppSizes {
  const AppSizes._(this._shortestSide);

  factory AppSizes.of(BuildContext context) =>
      AppSizes._(MediaQuery.sizeOf(context).shortestSide);

  final double _shortestSide;

  double _pct(double pct, double min, double max) =>
      (_shortestSide * pct).clamp(min, max);

  /// Logo width: 45%, 60–360.
  double get logo => _pct(0.45, 60, 360);

  /// Small caption such as "Powered By": 3.5%, 6–14.
  double get caption => _pct(0.035, 6, 14);

  /// Brand / title such as "BillTrack": 5.5%, 8–22.
  double get title => _pct(0.055, 8, 22);

  /// Page heading such as "Welcome To BillTrack": 6.5%, 10–30.
  double get heading => _pct(0.065, 10, 30);

  /// Body and bullet text: 4%, 8–18.
  double get body => _pct(0.04, 8, 18);

  /// Button height: 6.5%, 36–56.
  double get buttonHeight => _pct(0.065, 36, 56);

  /// Vertical gap between sections: 4%, 6–32.
  double get gap => _pct(0.04, 6, 32);

  /// Button width for a given window width: 70%, 120–360.
  static double buttonWidth(double windowWidth) =>
      (windowWidth * 0.7).clamp(120.0, 360.0);

  /// Side padding for a given window width: 8%, 12–64.
  static double horizontalPadding(double windowWidth) =>
      (windowWidth * 0.08).clamp(12.0, 64.0);
}
