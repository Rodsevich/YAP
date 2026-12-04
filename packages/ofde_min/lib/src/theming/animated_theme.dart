import 'dart:async';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';

/// {@template of_animated_theme}
/// Animates theme changes with a circular reveal of the new theme over a
/// frozen snapshot of the previous one.
///
/// Wrap the app's `MaterialApp` with this widget and pass a [themeKey] that
/// changes whenever the resolved theme changes (e.g. the active spec id +
/// mode). When it changes, the current frame is captured with `toImageSync()`
/// and the new theme is revealed underneath with a growing circle from
/// [center] (or screen center). When animations are disabled (accessibility) it
/// falls back to the implicit cross-fade `MaterialApp` already does.
/// {@endtemplate}
class OfAnimatedTheme extends StatefulWidget {
  /// {@macro of_animated_theme}
  const OfAnimatedTheme({
    required this.themeKey,
    required this.child,
    this.duration = const Duration(milliseconds: 450),
    this.center,
    super.key,
  });

  /// Changes whenever the resolved theme changes; drives the transition.
  final Object themeKey;

  /// The themed subtree (typically a `MaterialApp`).
  final Widget child;

  /// Reveal duration.
  final Duration duration;

  /// Optional reveal origin (e.g. the tapped toggle position). Defaults to the
  /// screen center.
  final Offset? center;

  @override
  State<OfAnimatedTheme> createState() => _OfAnimatedThemeState();
}

class _OfAnimatedThemeState extends State<OfAnimatedTheme>
    with SingleTickerProviderStateMixin {
  final GlobalKey _boundaryKey = GlobalKey();

  // Created in initState, NOT lazily: a `late final` initialized on first use
  // would get created by dispose()'s `_controller.dispose()` when no theme
  // change ever animated — and creating a Ticker while the element tree is
  // being finalized throws "Looking up a deactivated widget's ancestor".
  late final AnimationController _controller;

  ui.Image? _snapshot;
  Offset? _origin;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..addStatusListener(_onStatus);
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      setState(() {
        _snapshot?.dispose();
        _snapshot = null;
      });
    }
  }

  @override
  void didUpdateWidget(OfAnimatedTheme oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.themeKey == oldWidget.themeKey) return;

    final disableAnimations =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final boundary =
        _boundaryKey.currentContext?.findRenderObject()
            as RenderRepaintBoundary?;
    if (disableAnimations || boundary == null || !boundary.hasSize) return;

    // Capture the LAST PAINTED frame straight from the boundary's layer.
    // `boundary.toImageSync()` asserts `!debugNeedsPaint`, and the boundary is
    // routinely dirty here: anything animating outside the Navigator (e.g. the
    // ink splash of the toggle that triggered the change) marks it needsPaint,
    // which crashed debug builds. The layer's slightly-stale raster is exactly
    // the semantics a "previous theme" snapshot wants. The reveal is cosmetic:
    // on any failure, skip the animation instead of crashing the app.
    // Reading (not mutating) the boundary's layer is the only way to
    // rasterize the last painted frame without tripping toImageSync's
    // `!debugNeedsPaint` assert.
    // ignore: invalid_use_of_protected_member
    final layer = boundary.layer;
    if (layer is! OffsetLayer) return;
    final ui.Image snapshot;
    try {
      snapshot = layer.toImageSync(Offset.zero & boundary.size);
    } on Object {
      return;
    }

    // Defer disposing the previous snapshot to after this frame: the retained
    // raster of the outgoing frame may still reference it (fast re-toggles).
    final previous = _snapshot;
    if (previous != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => previous.dispose());
    }
    _snapshot = snapshot;
    _origin = widget.center;
    unawaited(_controller.forward(from: 0));
  }

  @override
  void dispose() {
    _controller.dispose();
    _snapshot?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;
    return Stack(
      // Non-directional alignment + expand so this works above MaterialApp
      // (i.e. without an ambient Directionality) and the app fills the screen.
      alignment: Alignment.topLeft,
      fit: StackFit.expand,
      children: <Widget>[
        RepaintBoundary(key: _boundaryKey, child: widget.child),
        if (snapshot != null)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => ClipPath(
                  clipper: _RevealClipper(
                    center: _origin,
                    fraction: _controller.value,
                  ),
                  child: RawImage(image: snapshot, fit: BoxFit.fill),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Clips everything EXCEPT a growing circle, so the old-theme snapshot stays
/// visible outside the circle and the new theme shows through inside it.
class _RevealClipper extends CustomClipper<Path> {
  const _RevealClipper({required this.fraction, this.center});

  final double fraction;
  final Offset? center;

  @override
  Path getClip(Size size) {
    final origin = center ?? size.center(Offset.zero);
    final maxRadius = _maxDistanceToCorner(origin, size);
    final radius = maxRadius * fraction;
    return Path()
      ..addRect(Offset.zero & size)
      ..addOval(Rect.fromCircle(center: origin, radius: radius))
      ..fillType = PathFillType.evenOdd;
  }

  double _maxDistanceToCorner(Offset o, Size size) {
    final dx = o.dx > size.width / 2 ? o.dx : size.width - o.dx;
    final dy = o.dy > size.height / 2 ? o.dy : size.height - o.dy;
    return Offset(dx, dy).distance;
  }

  @override
  bool shouldReclip(_RevealClipper oldClipper) =>
      oldClipper.fraction != fraction || oldClipper.center != center;
}
