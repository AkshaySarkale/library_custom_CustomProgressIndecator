import 'package:flutter/material.dart';
import 'success_burst.dart';

class CustomLinearProgress extends StatefulWidget {
  final double? value;
  final Color? backgroundColor;
  final Color? color;
  final Animation<Color?>? valueColor;
  final double? minHeight;
  final String? semanticsLabel;
  final String? semanticsValue;
  final Gradient? gradient;
  final BorderRadius borderRadius;
  final Widget? movingWidget;
  final Curve motionCurve;
  final Duration animationDuration;
  final bool showSuccessBurst;

  const CustomLinearProgress({
    super.key,
    this.value,
    this.backgroundColor,
    this.color,
    this.valueColor,
    this.minHeight,
    this.semanticsLabel,
    this.semanticsValue,
    this.gradient,
    this.borderRadius = BorderRadius.zero,
    this.movingWidget,
    this.motionCurve = Curves.easeInOut,
    this.animationDuration = const Duration(milliseconds: 300),
    this.showSuccessBurst = false,
  });

  @override
  State<CustomLinearProgress> createState() => _CustomLinearProgressState();
}

class _CustomLinearProgressState extends State<CustomLinearProgress>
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
  void didUpdateWidget(CustomLinearProgress oldWidget) {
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

        Widget progressBar;
        if (widget.gradient == null) {
          progressBar = LinearProgressIndicator(
            value: widget.value == null ? null : currentProgress,
            backgroundColor: widget.backgroundColor,
            color: widget.color,
            valueColor: widget.valueColor,
            minHeight: widget.minHeight,
            semanticsLabel: widget.semanticsLabel,
            semanticsValue: widget.semanticsValue,
          );
        } else {
          progressBar = Container(
            width: double.infinity,
            height: widget.minHeight ?? 4.0,
            decoration: BoxDecoration(
              color: widget.backgroundColor ?? Colors.grey.withOpacity(0.2),
              borderRadius: widget.borderRadius,
            ),
            clipBehavior: Clip.antiAlias,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: constraints.maxWidth * currentProgress.clamp(0.0, 1.0),
                    height: double.infinity,
                    decoration: BoxDecoration(
                      gradient: widget.gradient,
                      borderRadius: widget.borderRadius,
                    ),
                  ),
                );
              },
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final double height = widget.minHeight ?? 4.0;
            final double burstX = constraints.maxWidth * currentProgress;
            final double burstY = height / 2;

            return Stack(
              clipBehavior: Clip.none,
              children: [
                progressBar,
                if (widget.movingWidget != null && widget.value != null)
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Transform.translate(
                        offset: Offset(constraints.maxWidth * currentProgress, 0),
                        child: FractionalTranslation(
                          translation: const Offset(-0.5, 0),
                          child: widget.movingWidget,
                        ),
                      ),
                    ),
                  ),
                if (_showBurst)
                  Positioned.fill(
                    child: SuccessBurst(
                      key: _burstKey,
                      position: Offset(burstX, burstY),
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
