import 'dart:async';
import 'package:material_ui/material_ui.dart';

/// Shared Material 3 Expressive motion tokens and reusable animation widgets.
///
/// Every helper checks [MediaQuery.disableAnimationsOf] so users who prefer
/// reduced motion receive instant transitions.
abstract final class AppMotion {
  static const Duration shortDuration = Duration(milliseconds: 180);
  static const Duration standardDuration = Duration(milliseconds: 260);
  static const Duration emphasizedDuration = Duration(milliseconds: 320);

  static const Curve standardCurve = Easing.standard;
  static const Curve emphasizedCurve = Easing.emphasizedDecelerate;
  static const Curve exitCurve = Easing.emphasizedAccelerate;

  static const int _maxStaggerIndex = 8;
  static const int _staggerStepMs = 35;

  /// Returns a capped stagger delay so long lists never feel sluggish.
  static Duration staggerDelay(int index) {
    final clamped = index.clamp(0, _maxStaggerIndex);
    return Duration(milliseconds: clamped * _staggerStepMs);
  }
}

/// Subtle fade + directional slide entrance that honors reduced motion.
class StaggeredEntrance extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration? delay;
  final Duration duration;
  final Offset beginOffset;
  final Curve curve;

  const StaggeredEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.delay,
    this.duration = AppMotion.emphasizedDuration,
    this.beginOffset = const Offset(0, 14),
    this.curve = AppMotion.emphasizedCurve,
  });

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;
  Timer? _delayTimer;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1.0;
      return;
    }

    final effectiveDelay = widget.delay ?? AppMotion.staggerDelay(widget.index);
    if (effectiveDelay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(effectiveDelay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      child: widget.child,
      builder: (context, child) {
        final t = _animation.value;
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(
              widget.beginOffset.dx * (1 - t),
              widget.beginOffset.dy * (1 - t),
            ),
            child: child,
          ),
        );
      },
    );
  }
}

/// Subtle scale + fade entrance for hero badges, logos, and icons.
class GentleScaleEntrance extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double beginScale;
  final Curve curve;

  const GentleScaleEntrance({
    super.key,
    required this.child,
    this.duration = AppMotion.emphasizedDuration,
    this.beginScale = 0.9,
    this.curve = AppMotion.emphasizedCurve,
  });

  @override
  State<GentleScaleEntrance> createState() => _GentleScaleEntranceState();
}

class _GentleScaleEntranceState extends State<GentleScaleEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1.0;
    } else {
      _controller.forward();
    }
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
      child: widget.child,
      builder: (context, child) {
        final t = _animation.value;
        final scale = widget.beginScale + (1 - widget.beginScale) * t;
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.scale(scale: scale, child: child),
        );
      },
    );
  }
}

/// Pre-configured [AnimatedSwitcher] with crisp fade + subtle vertical slide.
class ContentSwitcher extends StatelessWidget {
  final Widget child;
  final Duration duration;

  const ContentSwitcher({
    super.key,
    required this.child,
    this.duration = AppMotion.standardDuration,
  });

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return child;
    }
    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: AppMotion.emphasizedCurve,
      switchOutCurve: AppMotion.exitCurve,
      transitionBuilder: (child, animation) {
        final slide = Tween<Offset>(
          begin: const Offset(0, 0.04),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
      child: child,
    );
  }
}

/// Rolling numeric ticker using [AnimatedSwitcher] for cart quantities & totals.
class RollingCounterText extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const RollingCounterText({
    super.key,
    required this.text,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Text(text, style: style);
    }
    return AnimatedSwitcher(
      duration: AppMotion.standardDuration,
      switchInCurve: AppMotion.emphasizedCurve,
      switchOutCurve: AppMotion.exitCurve,
      transitionBuilder: (child, animation) {
        final slide = Tween<Offset>(
          begin: const Offset(0, 0.5),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
      child: Text(
        text,
        key: ValueKey<String>(text),
        style: style,
      ),
    );
  }
}
