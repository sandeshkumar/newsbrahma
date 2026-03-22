import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Authentic Flipboard-style page flip animation.
///
/// Implements the real Flipboard two-phase fold:
///   Phase 1 (0→90°): Bottom half of current page folds upward, revealing
///     the next page's bottom half behind it.
///   Phase 2 (90→0°): Top half of the NEXT page unfolds downward,
///     landing flat. No single panel ever rotates more than 90°.
class FlipboardPageView extends StatefulWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final ValueChanged<int>? onPageChanged;

  const FlipboardPageView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.onPageChanged,
  });

  @override
  State<FlipboardPageView> createState() => _FlipboardPageViewState();
}

class _FlipboardPageViewState extends State<FlipboardPageView>
    with SingleTickerProviderStateMixin {
  int _currentPage = 0;

  /// 0.0 = flat. Positive = going forward. Negative = going backward.
  /// Range: -1.0 to 1.0. 0→0.5 = phase 1, 0.5→1.0 = phase 2.
  double _dragProgress = 0.0;

  late AnimationController _controller;
  double _animStart = 0.0;
  double _animEnd = 0.0;

  Widget? _cachedCurrent;
  Widget? _cachedOther;
  int _cachedOtherIndex = -1;

  static const double _perspective = 0.001;

  bool get _canGoNext => _currentPage < widget.itemCount - 1;
  bool get _canGoPrev => _currentPage > 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this)
      ..addListener(_onAnimate)
      ..addStatusListener(_onAnimStatus);
  }

  @override
  void didUpdateWidget(covariant FlipboardPageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.itemCount != oldWidget.itemCount) {
      // Clamp current page when item count changes (e.g. tab switch)
      final maxPage = widget.itemCount > 0 ? widget.itemCount - 1 : 0;
      final clamped = _currentPage.clamp(0, maxPage);
      if (clamped != _currentPage) {
        _currentPage = clamped;
        _dragProgress = 0.0;
        _clearCache();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onAnimate() {
    setState(() {
      final t = Curves.easeInOutCubic.transform(_controller.value);
      _dragProgress = _animStart + (_animEnd - _animStart) * t;
    });
  }

  void _onAnimStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    setState(() {
      if (_animEnd >= 1.0 && _canGoNext) {
        _currentPage++;
        HapticFeedback.lightImpact();
        widget.onPageChanged?.call(_currentPage);
      } else if (_animEnd <= -1.0 && _canGoPrev) {
        _currentPage--;
        HapticFeedback.lightImpact();
        widget.onPageChanged?.call(_currentPage);
      }
      _dragProgress = 0.0;
      _animStart = 0.0;
      _animEnd = 0.0;
      _clearCache();
    });
  }

  void _clearCache() {
    _cachedCurrent = null;
    _cachedOther = null;
    _cachedOtherIndex = -1;
  }

  void _onDragUpdate(DragUpdateDetails details) {
    if (_controller.isAnimating) return;
    final dy = details.primaryDelta ?? 0.0;
    final h = context.size?.height ?? 600.0;

    setState(() {
      _dragProgress += -dy / (h * 0.45);
      if (!_canGoNext && _dragProgress > 0.0) _dragProgress = 0.0;
      if (!_canGoPrev && _dragProgress < 0.0) _dragProgress = 0.0;
      _dragProgress = _dragProgress.clamp(-1.0, 1.0);
    });
  }

  void _onDragEnd(DragEndDetails details) {
    if (_controller.isAnimating) return;
    if (_dragProgress == 0.0) return;

    final vel = details.primaryVelocity ?? 0.0;
    final abs = _dragProgress.abs();
    final goingForward = _dragProgress > 0.0;

    bool complete;
    if (vel.abs() > 400) {
      complete = goingForward ? vel < 0 : vel > 0;
    } else {
      complete = abs > 0.2;
    }

    if (goingForward && !_canGoNext) complete = false;
    if (!goingForward && !_canGoPrev) complete = false;

    _animStart = _dragProgress;
    _animEnd = complete ? (goingForward ? 1.0 : -1.0) : 0.0;

    final distance = (_animEnd - _animStart).abs();
    final ms = (200 + distance * 350).round();
    _controller.duration = Duration(milliseconds: ms);

    _controller.reset();
    _controller.forward();
  }

  Widget _buildPage(int index) {
    return RepaintBoundary(child: widget.itemBuilder(context, index));
  }

  Widget _getCurrentPage() {
    _cachedCurrent ??= _buildPage(_currentPage);
    return _cachedCurrent!;
  }

  Widget _getOtherPage(int index) {
    if (_cachedOtherIndex != index) {
      _cachedOther = _buildPage(index);
      _cachedOtherIndex = index;
    }
    return _cachedOther!;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragUpdate: _onDragUpdate,
      onVerticalDragEnd: _onDragEnd,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          final halfH = h / 2;

          if (_dragProgress == 0.0) {
            return SizedBox.expand(child: _getCurrentPage());
          }

          final currentPage = _getCurrentPage();

          if (_dragProgress > 0.0 && _canGoNext) {
            final nextPage = _getOtherPage(_currentPage + 1);
            return _forwardFlip(w, h, halfH, currentPage, nextPage);
          }

          if (_dragProgress < 0.0 && _canGoPrev) {
            final prevPage = _getOtherPage(_currentPage - 1);
            return _backwardFlip(w, h, halfH, currentPage, prevPage);
          }

          return SizedBox.expand(child: currentPage);
        },
      ),
    );
  }

  /// Two-phase forward flip (swipe up):
  ///   Phase 1 (p 0→0.5): Bottom half of current page folds up (0→90°).
  ///   Phase 2 (p 0.5→1.0): Top half of next page unfolds down (90→0°).
  Widget _forwardFlip(
      double w, double h, double halfH, Widget current, Widget next) {
    final p = _dragProgress.clamp(0.0, 1.0);
    final isPhase1 = p <= 0.5;
    final phase1P = (p * 2).clamp(0.0, 1.0); // 0→1 during phase 1
    final phase2P = ((p - 0.5) * 2).clamp(0.0, 1.0); // 0→1 during phase 2

    if (isPhase1) {
      return _forwardPhase1(w, h, halfH, current, next, phase1P);
    } else {
      return _forwardPhase2(w, h, halfH, current, next, phase2P);
    }
  }

  Widget _forwardPhase1(double w, double h, double halfH, Widget current,
      Widget next, double t) {
    final angle = -t * (math.pi / 2);
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // Next page bottom half (revealed behind the fold)
        Positioned(
          top: halfH, left: 0, right: 0, height: halfH,
          child: Stack(
            children: [
              _clipHalf(w, h, next, top: false),
              IgnorePointer(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.4 * (1.0 - t)),
                ),
              ),
            ],
          ),
        ),
        // Current page top half (static)
        Positioned(
          top: 0, left: 0, right: 0, height: halfH,
          child: _clipHalf(w, h, current, top: true),
        ),
        // Current page bottom half (folding: 0° → 90°)
        Positioned(
          top: halfH, left: 0, right: 0, height: halfH,
          child: Transform(
            alignment: Alignment.topCenter,
            transform: Matrix4.identity()
              ..setEntry(3, 2, _perspective)
              ..rotateX(angle),
            child: Stack(
              children: [
                SizedBox(
                  width: w, height: halfH,
                  child: _clipHalf(w, h, current, top: false),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: 0.5 * t),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Fold crease
        Positioned(
          top: halfH - 0.5, left: 0, right: 0, height: 1,
          child: IgnorePointer(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _forwardPhase2(double w, double h, double halfH, Widget current,
      Widget next, double t) {
    final angle = (1.0 - t) * (math.pi / 2);
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // Next page bottom half (static, fully visible)
        Positioned(
          top: halfH, left: 0, right: 0, height: halfH,
          child: _clipHalf(w, h, next, top: false),
        ),
        // Current page top half (facing page, under unfolding panel)
        Positioned(
          top: 0, left: 0, right: 0, height: halfH,
          child: Stack(
            children: [
              _clipHalf(w, h, current, top: true),
              IgnorePointer(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.35 * (1.0 - t)),
                ),
              ),
            ],
          ),
        ),
        // Next page top half (unfolding: 90° → 0°)
        Positioned(
          top: 0, left: 0, right: 0, height: halfH,
          child: Transform(
            alignment: Alignment.bottomCenter,
            transform: Matrix4.identity()
              ..setEntry(3, 2, _perspective)
              ..rotateX(angle),
            child: Stack(
              children: [
                SizedBox(
                  width: w, height: halfH,
                  child: _clipHalf(w, h, next, top: true),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: 0.5 * (1.0 - t)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Fold crease
        Positioned(
          top: halfH - 0.5, left: 0, right: 0, height: 1,
          child: IgnorePointer(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),
        ),
      ],
    );
  }

  /// Two-phase backward flip (swipe down):
  ///   Phase 1 (p 0→0.5): Top half of current page folds down (0→90°).
  ///   Phase 2 (p 0.5→1.0): Bottom half of prev page unfolds up (90→0°).
  Widget _backwardFlip(
      double w, double h, double halfH, Widget current, Widget prev) {
    final p = (-_dragProgress).clamp(0.0, 1.0);
    final isPhase1 = p <= 0.5;
    final phase1P = (p * 2).clamp(0.0, 1.0);
    final phase2P = ((p - 0.5) * 2).clamp(0.0, 1.0);

    if (isPhase1) {
      return _backwardPhase1(w, h, halfH, current, prev, phase1P);
    } else {
      return _backwardPhase2(w, h, halfH, current, prev, phase2P);
    }
  }

  Widget _backwardPhase1(double w, double h, double halfH, Widget current,
      Widget prev, double t) {
    final angle = t * (math.pi / 2);
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // Prev page top half (revealed behind fold)
        Positioned(
          top: 0, left: 0, right: 0, height: halfH,
          child: Stack(
            children: [
              _clipHalf(w, h, prev, top: true),
              IgnorePointer(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.4 * (1.0 - t)),
                ),
              ),
            ],
          ),
        ),
        // Current page bottom half (static)
        Positioned(
          top: halfH, left: 0, right: 0, height: halfH,
          child: _clipHalf(w, h, current, top: false),
        ),
        // Current page top half (folding down: 0° → 90°)
        Positioned(
          top: 0, left: 0, right: 0, height: halfH,
          child: Transform(
            alignment: Alignment.bottomCenter,
            transform: Matrix4.identity()
              ..setEntry(3, 2, _perspective)
              ..rotateX(angle),
            child: Stack(
              children: [
                SizedBox(
                  width: w, height: halfH,
                  child: _clipHalf(w, h, current, top: true),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: 0.5 * t),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Fold crease
        Positioned(
          top: halfH - 0.5, left: 0, right: 0, height: 1,
          child: IgnorePointer(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _backwardPhase2(double w, double h, double halfH, Widget current,
      Widget prev, double t) {
    final angle = -(1.0 - t) * (math.pi / 2);
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // Prev page top half (static, fully visible)
        Positioned(
          top: 0, left: 0, right: 0, height: halfH,
          child: _clipHalf(w, h, prev, top: true),
        ),
        // Current page bottom half (underneath unfolding panel)
        Positioned(
          top: halfH, left: 0, right: 0, height: halfH,
          child: Stack(
            children: [
              _clipHalf(w, h, current, top: false),
              IgnorePointer(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.35 * (1.0 - t)),
                ),
              ),
            ],
          ),
        ),
        // Prev page bottom half (unfolding up: 90° → 0°)
        Positioned(
          top: halfH, left: 0, right: 0, height: halfH,
          child: Transform(
            alignment: Alignment.topCenter,
            transform: Matrix4.identity()
              ..setEntry(3, 2, _perspective)
              ..rotateX(angle),
            child: Stack(
              children: [
                SizedBox(
                  width: w, height: halfH,
                  child: _clipHalf(w, h, prev, top: false),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: 0.5 * (1.0 - t)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Fold crease
        Positioned(
          top: halfH - 0.5, left: 0, right: 0, height: 1,
          child: IgnorePointer(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),
        ),
      ],
    );
  }

  /// Clips the top or bottom half of a full-height page widget.
  Widget _clipHalf(double w, double h, Widget child, {required bool top}) {
    return SizedBox(
      width: w,
      height: h / 2,
      child: ClipRect(
        child: OverflowBox(
          minWidth: w,
          maxWidth: w,
          minHeight: h,
          maxHeight: h,
          alignment: top ? Alignment.topCenter : Alignment.bottomCenter,
          child: child,
        ),
      ),
    );
  }
}
