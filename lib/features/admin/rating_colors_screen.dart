import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/rating_scale.dart';
import '../../providers.dart';
import '../../ui/colors.dart';

/// Admin: choose the colour for each rating. Changes sync to every device.
/// Shows a live preview and flags colours that are hard to see on the plan
/// (WCAG 2.2 non-text contrast, 3:1) or too close to another rating.
class RatingColorsScreen extends ConsumerStatefulWidget {
  const RatingColorsScreen({super.key});
  @override
  ConsumerState<RatingColorsScreen> createState() => _RatingColorsScreenState();
}

/// iOS system colours (light), plus darker variants that pass 3:1 on white.
const palette = <int>[
  0xFF248A3D, 0xFF34C759, 0xFF30B0C7, 0xFF007AFF, 0xFF5856D6, 0xFFAF52DE,
  0xFFFFCC00, 0xFFB25000, 0xFFFF9500, 0xFFC93400, 0xFFFF3B30, 0xFFD70015,
  0xFFFF2D55, 0xFFA2845E, 0xFF8E8E93, 0xFF636366, 0xFF1D1D1F, 0xFFAEAEB2,
];

const planBackground = 0xFFFBFBFD;

class _RatingColorsScreenState extends ConsumerState<RatingColorsScreen> {
  late Map<int, int> _colors = {for (final v in activeScale.value.values) v.value: v.colorHex};
  bool _saving = false;

  Map<int, int> get _saved => {for (final v in activeScale.value.values) v.value: v.colorHex};
  bool get _dirty => _saved.entries.any((e) => _colors[e.key] != e.value);

  @override
  Widget build(BuildContext context) {
    final scale = activeScale.value.withColors(_colors);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Rating colours'),
        // Cancel leaves without saving and returns to Admin.
        leading: CupertinoButton(padding: EdgeInsets.zero, onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _dirty && !_saving ? _save : null,
          child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w600)),
        ),
      ),
      child: SafeArea(
        child: ListView(children: [
          CupertinoListSection.insetGrouped(
            header: const Text('Preview'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Wrap(spacing: 14, runSpacing: 10, children: [
                  for (final v in scale.values.where((v) => !v.excluded))
                    Row(mainAxisSize: MainAxisSize.min, children: [
                      _Dot(color: v.colorHex, label: '${v.value}'),
                      const SizedBox(width: 6),
                      Text(v.label),
                    ]),
                ]),
              ),
            ],
          ),
          CupertinoListSection.insetGrouped(
            header: const Text('Ratings'),
            footer: const Text('Every device picks up new colours at its next sync. The number on each dot stays, so colour is never the only signal.'),
            children: [
              for (final v in scale.values)
                CupertinoListTile(
                  leading: _Dot(color: v.colorHex, label: v.excluded ? '–' : '${v.value}'),
                  title: Text(v.label),
                  subtitle: _warning(v, scale) == null
                      ? Text(_hex(v.colorHex), style: TextStyle(color: secondary))
                      : Text(_warning(v, scale)!, style: const TextStyle(color: CupertinoColors.systemOrange)),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => _pick(v),
                ),
            ],
          ),
          CupertinoListSection.insetGrouped(children: [
            CupertinoListTile(
              title: const Text('Reset to standard colours', style: TextStyle(color: CupertinoColors.systemRed)),
              onTap: () => setState(() => _colors = {for (final v in ConditionScale.standard.values) v.value: v.colorHex}),
            ),
          ]),
        ]),
      ),
    );
  }

  String? _warning(RatingValue v, ConditionScale scale) {
    final c = contrastRatio(v.colorHex, planBackground);
    for (final o in scale.values) {
      if (o.value != v.value && !o.excluded && !v.excluded && _distance(o.colorHex, v.colorHex) < 40) {
        return 'Looks like ${o.label}: pick a more distinct colour';
      }
    }
    if (c < 3 && !v.excluded) return 'Low contrast on the plan (${c.toStringAsFixed(1)}:1; 3:1 recommended)';
    return null;
  }

  Future<void> _pick(RatingValue v) async {
    final chosen = await showCupertinoModalPopup<int>(context: context, builder: (c) => _PickerSheet(rating: v, current: _colors[v.value]!));
    if (chosen != null) setState(() => _colors[v.value] = chosen);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(repoProvider).updateScaleColors(_colors);
      activeScale.value = activeScale.value.withColors(_colors);
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _PickerSheet extends StatefulWidget {
  const _PickerSheet({required this.rating, required this.current});
  final RatingValue rating;
  final int current;
  @override
  State<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends State<_PickerSheet> {
  late final _hexCtrl = TextEditingController(text: _hex(widget.current).substring(1));
  late int _color = widget.current;

  @override
  Widget build(BuildContext context) {
    return CupertinoPopupSurface(
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Colour for ${widget.rating.label}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Wrap(spacing: 10, runSpacing: 10, children: [
              for (final c in palette)
                Semantics(
                  button: true,
                  selected: c == _color,
                  label: _hex(c),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      _color = c;
                      _hexCtrl.text = _hex(c).substring(1);
                    }),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Color(c),
                        shape: BoxShape.circle,
                        border: Border.all(color: c == _color ? CupertinoColors.activeBlue : const Color(0x22000000), width: c == _color ? 3 : 1),
                      ),
                    ),
                  ),
                ),
            ]),
            const SizedBox(height: 14),
            Row(children: [
              _Dot(color: _color, label: widget.rating.excluded ? '–' : '${widget.rating.value}'),
              const SizedBox(width: 10),
              Expanded(
                child: CupertinoTextField(
                  controller: _hexCtrl,
                  prefix: const Padding(padding: EdgeInsets.only(left: 8), child: Text('#')),
                  placeholder: 'RRGGBB',
                  maxLength: 6,
                  onChanged: (s) {
                    final v = int.tryParse(s, radix: 16);
                    if (s.length == 6 && v != null) setState(() => _color = 0xFF000000 | v);
                  },
                ),
              ),
              const SizedBox(width: 10),
              CupertinoButton.filled(onPressed: () => Navigator.pop(context, _color), child: const Text('Use')),
            ]),
          ]),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, required this.label});
  final int color;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: Color(color), shape: BoxShape.circle, border: Border.all(color: const Color(0x33000000))),
        child: Text(label, style: TextStyle(fontWeight: FontWeight.w700, color: Color(textColorOn(color)))),
      );
}

String _hex(int argb) => '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// Weighted RGB distance: a quick check that two ratings aren't near-identical.
double _distance(int a, int b) {
  final dr = ((a >> 16) & 0xFF) - ((b >> 16) & 0xFF), dg = ((a >> 8) & 0xFF) - ((b >> 8) & 0xFF), db = (a & 0xFF) - (b & 0xFF);
  return math.sqrt(dr * dr * 0.3 + dg * dg * 0.59 + db * db * 0.11);
}
