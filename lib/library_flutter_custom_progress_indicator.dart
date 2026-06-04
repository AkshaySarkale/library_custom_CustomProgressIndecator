library library_flutter_custom_progress_indicator;

import 'package:flutter/material.dart';
import 'src/circular_progress.dart';
import 'src/linear_progress.dart';

export 'src/circular_progress.dart';
export 'src/linear_progress.dart';

class CustomProgressIndicator extends StatelessWidget {
  final Widget _indicator;

  const CustomProgressIndicator._(this._indicator, {super.key});

  /// Creates a circular progress indicator.
  factory CustomProgressIndicator.circular({
    Key? key,
    double? value,
    Color? backgroundColor,
    Color? color,
    double strokeWidth = 4.0,
    bool showPercentage = false,
    TextStyle? percentageTextStyle,
    Widget? movingWidget,
    Curve motionCurve = Curves.easeInOut,
    Duration animationDuration = const Duration(milliseconds: 300),
    bool orbiting = true,
    bool showSuccessBurst = false,
  }) {
    return CustomProgressIndicator._(
      CustomCircularProgress(
        key: key,
        value: value,
        backgroundColor: backgroundColor,
        color: color,
        strokeWidth: strokeWidth,
        showPercentage: showPercentage,
        percentageTextStyle: percentageTextStyle,
        movingWidget: movingWidget,
        motionCurve: motionCurve,
        animationDuration: animationDuration,
        orbiting: orbiting,
        showSuccessBurst: showSuccessBurst,
      ),
      key: key,
    );
  }

  /// Creates a linear progress indicator with optional gradient and border radius.
  factory CustomProgressIndicator.linear({
    Key? key,
    double? value,
    Color? backgroundColor,
    Color? color,
    double? minHeight,
    Gradient? gradient,
    BorderRadius borderRadius = BorderRadius.zero,
    Widget? movingWidget,
    Curve motionCurve = Curves.easeInOut,
    Duration animationDuration = const Duration(milliseconds: 300),
    bool showSuccessBurst = false,
  }) {
    return CustomProgressIndicator._(
      CustomLinearProgress(
        key: key,
        value: value,
        backgroundColor: backgroundColor,
        color: color,
        minHeight: minHeight,
        gradient: gradient,
        borderRadius: borderRadius,
        movingWidget: movingWidget,
        motionCurve: motionCurve,
        animationDuration: animationDuration,
        showSuccessBurst: showSuccessBurst,
      ),
      key: key,
    );
  }

  /// Creates a standard linear progress indicator wrapper.
  factory CustomProgressIndicator.normal({
    Key? key,
    double? value,
    Color? backgroundColor,
    Color? color,
    double? minHeight,
    bool showSuccessBurst = false,
  }) {
    return CustomProgressIndicator._(
      CustomLinearProgress(
        key: key,
        value: value,
        backgroundColor: backgroundColor,
        color: color,
        minHeight: minHeight,
        showSuccessBurst: showSuccessBurst,
      ),
      key: key,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _indicator;
  }
}
