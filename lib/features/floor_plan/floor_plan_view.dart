import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind, kPrimaryMouseButton, kMiddleMouseButton, kSecondaryMouseButton;
import 'package:vector_math/vector_math_64.dart' show Vector3;

import '../../ui/colors.dart';
import 'plan_model.dart';
import 'plan_selection.dart';

/// Status of a room for coloring: null = not surveyed, -1 = in progress,
/// 0 = all N/A, 1..5 = worst rating.
typedef RoomStatus = int? Function(int sourceRoomId);

class FloorPlanView extends StatefulWidget {
  const FloorPlanView({
    super.key,
    required this.plan,
    required this.activeRoomIds,
    required this.status,
    required this.selected,
    required this.mode,
    required this.onTapRoom,
    required this.onLasso,
    this.labelOf,
    this.flagged,
  });
  final FloorPlanData plan;
  final Set<int> activeRoomIds; // rooms on the floor being surveyed
  final RoomStatus status;
  final Set<int> selected;
  final SelectMode mode;
  final ValueChanged<int> onTapRoom;
  final ValueChanged<List<Offset>> onLasso;
  final String Function(int sourceRoomId)? labelOf;

  /// Rooms that get a small red "!" flag (any Critical item).
  final bool Function(int sourceRoomId)? flagged;

  @override
  State<FloorPlanView> createState() => FloorPlanViewState();
}

class FloorPlanViewState extends State<FloorPlanView> {
  final _tc = TransformationController();
  List<Offset>? _lasso;
  Size? _viewport;

  // Lasso vs pinch: one finger draws only after it has moved a little with no
  // second finger down; a second finger cancels the lasso and pinches instead.
  final _down = <int, Offset>{}; // pointer -> scene position at touch down
  int? _lassoPointer;
  bool _pinched = false; // set by a second finger; cleared when all fingers lift
  Duration? _downAt;
  static const _lassoSlop = 10.0; // screen points before a drag becomes a lasso
  static const _lassoDelay = Duration(milliseconds: 100); // time for a second finger to land

  void _pointerDown(PointerDownEvent e) {
    if (e.kind == PointerDeviceKind.mouse && e.buttons != kPrimaryMouseButton) return;
    _down[e.pointer] = _tc.toScene(e.localPosition);
    if (_down.length == 1) _downAt = e.timeStamp;
    if (_down.length >= 2) {
      _pinched = true;
      // Pinch or two-finger pan: drop any lasso just started and let the viewer move.
      setState(() {
        _lasso = null;
        _lassoPointer = null;
      });
    }
  }

  void _pointerMove(PointerMoveEvent e) {
    if (widget.mode != SelectMode.lasso || _pinched || _down.length != 1 || !_down.containsKey(e.pointer)) return;
    if (_lassoPointer == null) {
      final here = _tc.toScene(e.localPosition);
      final moved = (here - _down[e.pointer]!).distance * _scale;
      final waited = _downAt == null || e.kind == PointerDeviceKind.mouse || e.timeStamp - _downAt! >= _lassoDelay;
      if (moved < _lassoSlop || !waited) return;
      setState(() {
        _lassoPointer = e.pointer;
        _lasso = [_down[e.pointer]!, here];
      });
    } else if (_lassoPointer == e.pointer) {
      setState(() => _lasso!.add(_tc.toScene(e.localPosition)));
    }
  }

  void _pointerEnd(PointerEvent e) {
    final wasLasso = _lassoPointer == e.pointer;
    _down.remove(e.pointer);
    if (_down.isEmpty) _pinched = false;
    if (!wasLasso) {
      if (_down.isEmpty) setState(() {}); // re-enable one-finger lasso after a pinch
      return;
    }
    final l = _lasso;
    setState(() {
      _lasso = null;
      _lassoPointer = null;
    });
    if (l != null && e is PointerUpEvent) widget.onLasso(l);
  }

  bool _fitted = false;

  double get _scale => _tc.value.getMaxScaleOnAxis();

  @visibleForTesting
  double get scaleForTest => _scale;

  void fit({Iterable<int>? toRooms}) {
    final vp = _viewport;
    if (vp == null) return;
    Rect r = Offset.zero & widget.plan.size;
    final ids = (toRooms ?? widget.activeRoomIds).toSet();
    final pts = [
      for (final room in widget.plan.rooms)
        if (ids.contains(room.sourceRoomId)) room.center,
    ];
    if (pts.isNotEmpty) {
      final xs = pts.map((p) => p.dx), ys = pts.map((p) => p.dy);
      r = Rect.fromLTRB(xs.reduce(math.min), ys.reduce(math.min), xs.reduce(math.max), ys.reduce(math.max)).inflate(150);
    }
    final s = math.min(vp.width / r.width, vp.height / r.height);
    final dx = (vp.width - r.width * s) / 2 - r.left * s;
    final dy = (vp.height - r.height * s) / 2 - r.top * s;
    _tc.value = Matrix4.identity()
      ..translateByVector3(Vector3(dx, dy, 0))
      ..scaleByVector3(Vector3(s, s, 1));
  }

  void zoomBy(double f) {
    final vp = _viewport;
    if (vp == null) return;
    final c = Offset(vp.width / 2, vp.height / 2);
    final p = _tc.toScene(c);
    _tc.value = _tc.value.clone()
      ..translateByVector3(Vector3(p.dx, p.dy, 0))
      ..scaleByVector3(Vector3(f, f, 1))
      ..translateByVector3(Vector3(-p.dx, -p.dy, 0));
  }

  @override
  Widget build(BuildContext context) {
    final lassoMode = widget.mode == SelectMode.lasso;
    return LayoutBuilder(
      builder: (context, box) {
        _viewport = box.biggest;
        if (!_fitted) {
          _fitted = true;
          WidgetsBinding.instance.addPostFrameCallback((_) => fit());
        }
        final colors = _PlanColors.of(context);
        return ColoredBox(
          color: colors.background,
          // In lasso mode one finger draws; two fingers (pinch) still pan and zoom.
          // With a mouse, right- or middle-drag pans in either mode.
          // The lasso listens on the whole viewport (not just the drawing), so a
          // lasso can start anywhere, including outside the building.
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: _pointerDown,
            onPointerUp: _pointerEnd,
            onPointerCancel: _pointerEnd,
            onPointerMove: (e) {
              if (e.kind == PointerDeviceKind.mouse && e.buttons & (kSecondaryMouseButton | kMiddleMouseButton) != 0) {
                _tc.value = Matrix4.translationValues(e.delta.dx, e.delta.dy, 0) * _tc.value;
                return;
              }
              _pointerMove(e);
            },
            child: InteractiveViewer(
              transformationController: _tc,
              constrained: false,
              boundaryMargin: const EdgeInsets.all(double.infinity),
              minScale: 0.01,
              maxScale: 40,
              // In lasso mode one finger draws, so the viewer only pans once a
              // second finger is down (pinch to zoom, two-finger pan).
              panEnabled: !lassoMode || _down.length >= 2,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (d) {
                  final room = hitRoom(widget.plan, d.localPosition, 16 / _scale);
                  if (room != null && widget.activeRoomIds.contains(room.sourceRoomId)) widget.onTapRoom(room.sourceRoomId);
                },
                child: AnimatedBuilder(
                  animation: _tc,
                  builder: (context, _) => CustomPaint(
                    size: widget.plan.size,
                    painter: _PlanPainter(
                      plan: widget.plan,
                      scale: _scale,
                      visible: _visibleRect(),
                      active: widget.activeRoomIds,
                      status: widget.status,
                      selected: widget.selected,
                      lasso: _lasso,
                      colors: colors,
                      labelOf: widget.labelOf,
                      flagged: widget.flagged,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Rect _visibleRect() {
    final vp = _viewport ?? Size.zero;
    return Rect.fromPoints(_tc.toScene(Offset.zero), _tc.toScene(Offset(vp.width, vp.height)));
  }
}

class _PlanColors {
  _PlanColors(this.background, this.wall, this.thin, this.glazing, this.selection, this.ink);
  final Color background, wall, thin, glazing, selection, ink;
  static _PlanColors of(BuildContext c) {
    final dark = CupertinoTheme.brightnessOf(c) == Brightness.dark;
    return dark
        ? _PlanColors(
            const Color(0xFF111114),
            const Color(0xFFD8D8DE),
            const Color(0xFF6E6E73),
            const Color(0xFF3A8FB7),
            const Color(0xFF0A84FF),
            CupertinoColors.white,
          )
        : _PlanColors(
            const Color(0xFFFBFBFD),
            const Color(0xFF1D1D1F),
            const Color(0xFF8E8E93),
            const Color(0xFF5AC8FA),
            const Color(0xFF007AFF),
            CupertinoColors.black,
          );
  }
}

class _PlanPainter extends CustomPainter {
  _PlanPainter({
    required this.plan,
    required this.scale,
    required this.visible,
    required this.active,
    required this.status,
    required this.selected,
    required this.lasso,
    required this.colors,
    this.labelOf,
    this.flagged,
  });
  final FloorPlanData plan;
  final double scale;
  final Rect visible;
  final Set<int> active;
  final RoomStatus status;
  final Set<int> selected;
  final List<Offset>? lasso;
  final _PlanColors colors;
  final String Function(int)? labelOf;
  final bool Function(int)? flagged;

  @override
  void paint(Canvas canvas, Size size) {
    final thin = Paint()
      ..style = PaintingStyle.stroke
      ..color = colors.thin
      ..strokeWidth = 0.6 / scale;
    final glaz = Paint()
      ..style = PaintingStyle.stroke
      ..color = colors.glazing
      ..strokeWidth = 0.6 / scale;
    final wall = Paint()
      ..style = PaintingStyle.stroke
      ..color = colors.wall
      ..strokeWidth = math.max(1.1 / scale, 0.9);
    for (final k in ['detl', 'fixt', 'stair', 'door']) {
      final p = plan.layers[k];
      if (p != null) canvas.drawPath(p, thin);
    }
    if (plan.layers['glaz'] != null) canvas.drawPath(plan.layers['glaz']!, glaz);
    if (plan.layers['wall'] != null) canvas.drawPath(plan.layers['wall']!, wall);

    final rpx = (1.5 + scale * 26).clamp(3.5, 14.0);
    final r = rpx / scale;
    final cull = visible.inflate(r * 3);
    final showLabels = scale > 0.32;
    for (final room in plan.rooms) {
      final c = room.center;
      if (!cull.contains(c)) continue;
      final isActive = active.contains(room.sourceRoomId);
      final st = isActive ? status(room.sourceRoomId) : null;
      final sel = selected.contains(room.sourceRoomId);

      if (room.hasOutline) {
        final path = Path()..addPolygon(room.outline!, true);
        canvas.drawPath(path, Paint()..color = (st == null || st < 0 ? CupertinoColors.systemGrey3 : ratingColor(st)).withValues(alpha: isActive ? .35 : .08));
        if (sel) {
          canvas.drawPath(
            path,
            Paint()
              ..style = PaintingStyle.stroke
              ..color = colors.selection
              ..strokeWidth = 3 / scale,
          );
        }
      }
      if (!isActive) continue;
      if (sel) {
        canvas.drawCircle(c, r * 1.75, Paint()..color = colors.selection.withValues(alpha: .25));
        canvas.drawCircle(
          c,
          r * 1.75,
          Paint()
            ..style = PaintingStyle.stroke
            ..color = colors.selection
            ..strokeWidth = 2.2 / scale,
        );
      }
      if (st == null || st < 0) {
        // Not surveyed: hollow ring. In progress: ring with a dot (shape, not color alone).
        canvas.drawCircle(c, r, Paint()..color = colors.background);
        canvas.drawCircle(
          c,
          r,
          Paint()
            ..style = PaintingStyle.stroke
            ..color = CupertinoColors.systemGrey
            ..strokeWidth = 2 / scale,
        );
        if (st == -1) canvas.drawCircle(c, r * .35, Paint()..color = CupertinoColors.systemGrey);
      } else {
        canvas.drawCircle(c, r, Paint()..color = ratingColor(st));
        if (st > 0 && rpx >= 9) _text(canvas, '$st', c, r * 1.15, onRating(st), bold: true);
      }
      if (st != 1 && (flagged?.call(room.sourceRoomId) ?? false)) {
        final fc = c + Offset(r * .8, -r * .8);
        canvas.drawCircle(fc, r * .45, Paint()..color = colors.background);
        canvas.drawCircle(fc, r * .38, Paint()..color = ratingColor(1));
        if (rpx >= 9) _text(canvas, '!', fc, r * .6, onRating(1), bold: true);
      }
      if (showLabels && labelOf != null) {
        _text(canvas, labelOf!(room.sourceRoomId), c + Offset(0, r * 1.9 + 8 / scale), 10 / scale, colors.ink);
      }
    }
    final l = lasso;
    if (l != null && l.length > 1) {
      final p = Path()..addPolygon(l, true);
      canvas.drawPath(p, Paint()..color = colors.selection.withValues(alpha: .12));
      canvas.drawPath(
        _dashed(p, 7 / scale, 5 / scale),
        Paint()
          ..style = PaintingStyle.stroke
          ..color = colors.selection
          ..strokeWidth = 2 / scale
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  /// Dotted lasso outline (Flutter paths have no native dash).
  static Path _dashed(Path src, double dash, double gap) {
    final out = Path();
    for (final m in src.computeMetrics()) {
      for (double d = 0; d < m.length; d += dash + gap) {
        out.addPath(m.extractPath(d, d + dash), Offset.zero);
      }
    }
    return out;
  }

  void _text(Canvas canvas, String s, Offset center, double size, Color color, {bool bold = false}) {
    final tp = TextPainter(
      text: TextSpan(
        text: s,
        style: TextStyle(fontSize: size, color: color, fontWeight: bold ? FontWeight.w700 : FontWeight.w600),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant _PlanPainter old) => true;
}
