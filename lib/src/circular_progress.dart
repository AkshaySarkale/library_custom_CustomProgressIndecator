import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'success_burst.dart';

class CustomCircularProgress extends StatefulWidget {
  final double? value;
  final Color? backgroundColor;
  final Color? color;
  final Animation<Color?>? valueColor;
  final double strokeWidth;
  final String? semanticsLabel;
  final String? semanticsValue;
  final bool showPercentage;
  final TextStyle? percentageTextStyle;
  final Widget? movingWidget;
  final Curve motionCurve;
  final Duration animationDuration;
  final bool orbiting;
  final bool showSuccessBurst;

  const CustomCircularProgress({
    super.key,
    this.value,
    this.backgroundColor,
    this.color,
    this.valueColor,
    this.strokeWidth = 4.0,
    this.semanticsLabel,
    this.semanticsValue,
    this.showPercentage = false,
    this.percentageTextStyle,
    this.movingWidget,
    this.motionCurve = Curves.easeInOut,
    this.animationDuration = const Duration(milliseconds: 300),
    this.orbiting = true,
    this.showSuccessBurst = false,
  });

  @override
  State<CustomCircularProgress> createState() => _CustomCircularProgressState();
}

class _CustomCircularProgressState extends State<CustomCircularProgress>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _showBurst = false;
  Key _burstKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _animation = Tween<double>(
      begin: widget.value ?? 0.0,
      end: widget.value ?? 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.motionCurve,
    ));
    
    if (widget.value == 1.0 && widget.showSuccessBurst) {
      _triggerBurst();
    }
  }

  @override
  void didUpdateWidget(CustomCircularProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      final double beginValue = _animation.value;
      _animation = Tween<double>(
        begin: beginValue,
        end: widget.value ?? 0.0,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: widget.motionCurve,
      ));
      _controller.reset();
      _controller.forward();

      if (widget.value == 1.0 && widget.showSuccessBurst && oldWidget.value != 1.0) {
        _triggerBurst();
      }
    }
  }

  void _triggerBurst() {
    setState(() {
      _showBurst = true;
      _burstKey = UniqueKey();
    });
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() => _showBurst = false);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final currentProgress = _animation.value;

        Widget indicator = CircularProgressIndicator(
          value: widget.value == null ? null : currentProgress,
          backgroundColor: widget.backgroundColor,
          color: widget.color,
          valueColor: widget.valueColor,
          strokeWidth: widget.strokeWidth,
          semanticsLabel: widget.semanticsLabel,
          semanticsValue: widget.semanticsValue,
        );

        return LayoutBuilder(
          builder: (context, constraints) {
            final double size = math.min(constraints.maxWidth, constraints.maxHeight);
            final double radius = (size - widget.strokeWidth) / 2;
            final double centerX = constraints.maxWidth / 2;
            final double centerY = constraints.maxHeight / 2;
            
            // Orbiting math: start at top (-pi/2)
            final double angle = -math.pi / 2 + (currentProgress * 2 * math.pi);

            return Stack(
              alignment: Alignment.center,
              children: [
                indicator,
                if (widget.showPercentage && widget.value != null)
                  Text(
                    '${(currentProgress * 100).toInt()}%',
                    style: widget.percentageTextStyle ??
                        const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                if (widget.movingWidget != null && widget.value != null)
                  Positioned.fill(
                    child: widget.orbiting
                        ? Transform.translate(
                            offset: Offset(
                              radius * math.cos(angle),
                              radius * math.sin(angle),
                            ),
                            child: Center(child: widget.movingWidget),
                          )
                        : Center(child: widget.movingWidget),
                  ),
                if (_showBurst)
                  Positioned.fill(
                    child: SuccessBurst(
                      key: _burstKey,
                      position: widget.orbiting 
                          ? Offset(centerX + radius * math.cos(angle), centerY + radius * math.sin(angle))
                          : Offset(centerX, centerY),
                      color: widget.color ?? Theme.of(context).primaryColor,
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
