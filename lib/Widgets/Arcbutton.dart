import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Reusable animated arc-progress button.
///
/// Final behavior:
/// - Initial state      -> border already visible (first step shown)
/// - 1st tap           -> border becomes larger (second-step state)
/// - 2nd tap           -> full outer border shown
/// - 3rd tap           -> onComplete called
///
/// Example usage:
/// ArcProgressButton(
///   totalSteps: 3,
///   onStepTap: () {
///     // page change
///   },
///   onComplete: () {
///     // navigate next
///   },
/// )
class ArcProgressButton extends StatefulWidget {
  /// Total visual steps of the arc.
  /// Keep this as 3 for the requested behavior:
  /// initial = step 1 visible
  /// tap 1 = step 2
  /// tap 2 = step 3 (full)
  final int totalSteps;

  /// Called on each tap while arc is progressing.
  final VoidCallback onStepTap;

  /// Called on the tap AFTER arc is fully filled.
  final VoidCallback onComplete;

  /// Icon inside the button.
  final IconData icon;

  /// Inner circle fill color.
  final Color innerColor;

  /// Animated arc stroke color.
  final Color arcColor;

  /// Halo background color.
  final Color haloColor;

  /// Diameter of the inner circle.
  final double innerSize;

  /// Diameter of the outer halo.
  final double outerSize;

  /// Icon color.
  final Color iconColor;

  const ArcProgressButton({
    super.key,
    required this.totalSteps,
    required this.onStepTap,
    required this.onComplete,
    this.icon = Icons.arrow_forward,
    this.innerColor = const Color(0xFF5DD9A4),
    this.arcColor = const Color(0xFF5DD9A4),
    this.haloColor = Colors.white,
    this.innerSize = 54,
    this.outerSize = 68,
    this.iconColor = Colors.black87,
  });

  @override
  State<ArcProgressButton> createState() => _ArcProgressButtonState();
}

class _ArcProgressButtonState extends State<ArcProgressButton>
    with SingleTickerProviderStateMixin {
  /// Start from step 1 so border is already visible on first page.
  late int _step;

  late AnimationController _arcController;
  late Animation<double> _arcAnim;

  /// This stores already visible sweep fraction.
  late double _previousSweep;

  @override
  void initState() {
    super.initState();

    _arcController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    // Initial visible border already present.
    // Example with totalSteps = 3:
    // initial = 1/3
    _step = 1;
    _previousSweep = _step / widget.totalSteps;

    _arcAnim = AlwaysStoppedAnimation(_previousSweep);
  }

  @override
  void dispose() {
    _arcController.dispose();
    super.dispose();
  }

  void _handleTap() {
    // If already full, next tap triggers completion
    if (_step >= widget.totalSteps) {
      widget.onComplete();
      return;
    }

    final double beginSweep = _previousSweep;

    setState(() {
      _step++;
    });

    final double targetSweep = _step / widget.totalSteps;

    _arcAnim = Tween<double>(
      begin: beginSweep,
      end: targetSweep,
    ).animate(
      CurvedAnimation(
        parent: _arcController,
        curve: Curves.easeInOut,
      ),
    );

    _arcController
      ..reset()
      ..forward();

    _previousSweep = targetSweep;

    widget.onStepTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _arcController,
        builder: (context, _) {
          final double sweep =
          _arcController.isAnimating ? _arcAnim.value : _previousSweep;

          return SizedBox(
            width: widget.outerSize + 10,
            height: widget.outerSize + 10,
            child: CustomPaint(
              painter: _ArcPainter(
                sweepFraction: sweep,
                arcColor: widget.arcColor,
                haloColor: widget.haloColor,
                outerSize: widget.outerSize,
              ),
              child: Center(
                child: Container(
                  width: widget.innerSize,
                  height: widget.innerSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.innerColor,
                  ),
                  child: Icon(
                    widget.icon,
                    color: widget.iconColor,
                    size: 22,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ─── Arc CustomPainter ────────────────────────────────────────────────────────
class _ArcPainter extends CustomPainter {
  final double sweepFraction; // 0.0 → 1.0
  final Color arcColor;
  final Color haloColor;
  final double outerSize;

  const _ArcPainter({
    required this.sweepFraction,
    required this.arcColor,
    required this.haloColor,
    required this.outerSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = outerSize / 2;

    // Halo background
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = haloColor
        ..style = PaintingStyle.fill,
    );

    // Arc border (already visible from start)
    final Rect rect = Rect.fromCircle(center: center, radius: radius - 2);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * sweepFraction,
      false,
      Paint()
        ..color = arcColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_ArcPainter oldDelegate) {
    return oldDelegate.sweepFraction != sweepFraction ||
        oldDelegate.arcColor != arcColor ||
        oldDelegate.haloColor != haloColor ||
        oldDelegate.outerSize != outerSize;
  }
}