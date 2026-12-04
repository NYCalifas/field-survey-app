import 'package:cupertino_ui/cupertino_ui.dart';

import '../domain/rating_scale.dart';
import 'colors.dart';

/// Segmented rating control: 5..1 and N/A. 44 pt minimum targets (HIG).
/// [value] is the current value; [mixed] shows that selected rooms differ;
/// [pending] is a value chosen but not yet applied (bulk update).
class RatingControl extends StatelessWidget {
  const RatingControl({super.key, this.value, this.pending, this.mixed = false, required this.onChanged});
  final int? value;
  final int? pending;
  final bool mixed;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final values = ConditionScale.standard.values;
    return Row(children: [
      for (final v in values)
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: _Seg(
              v: v,
              selected: pending != null ? pending == v.value : (!mixed && value == v.value),
              chosenPending: pending == v.value,
              onTap: () => onChanged(v.value),
            ),
          ),
        ),
    ]);
  }
}

class _Seg extends StatelessWidget {
  const _Seg({required this.v, required this.selected, required this.chosenPending, required this.onTap});
  final RatingValue v;
  final bool selected, chosenPending;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final bg = chosenPending
        ? CupertinoColors.activeBlue
        : selected
            ? ratingColor(v.value)
            : CupertinoColors.tertiarySystemFill.resolveFrom(context);
    final fg = chosenPending ? CupertinoColors.white : selected ? onRating(v.value) : CupertinoColors.label.resolveFrom(context);
    return Semantics(
      button: true,
      selected: selected,
      label: '${v.label}${v.excluded ? '' : ', ${v.value}'}',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(v.excluded ? '–' : '${v.value}', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: fg)),
            Text(v.label, maxLines: 1, overflow: TextOverflow.fade, softWrap: false, style: TextStyle(fontSize: 10, color: fg.withValues(alpha: .8))),
          ]),
        ),
      ),
    );
  }
}
