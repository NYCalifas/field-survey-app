import 'package:cupertino_ui/cupertino_ui.dart';

import '../../data/db.dart';
import '../../data/repository.dart';
import '../../domain/rating_scale.dart';
import '../../ui/colors.dart';
import '../../ui/dictation_button.dart';
import 'notes_widgets.dart';
import 'photo_strip.dart';
import '../../ui/rating_control.dart';
import 'floor_data.dart';

/// Side panel (iPad/Windows) or bottom sheet (iPhone) for the selected rooms.
/// Shared values show as they are; differing values show "Mixed values".
/// Only fields the user touches are written.
class BulkPanel extends StatefulWidget {
  const BulkPanel({
    super.key,
    required this.rooms,
    required this.items,
    required this.index,
    required this.onApply,
    required this.onRemove,
    required this.onOpenRoom,
    required this.onDone,
    required this.locked,
    this.weights = const {},
    this.surveyId,
    this.colorBy,
    this.onColorBy,
  });
  final List<Room> rooms;
  final List<(TemplateCategory, List<TemplateItem>)> items;
  final ObservationIndex index;
  /// Rating/priority patches, plus a note to add to each room's log ('' = none).
  final Future<void> Function(Map<String, ObservationPatch> patches, String note) onApply;
  final ValueChanged<Room> onRemove;
  final ValueChanged<Room> onOpenRoom;
  final VoidCallback onDone;
  final bool locked;
  /// Survey the photos belong to (photos only for a single selected room).
  final String? surveyId;
  /// Item weights for the overall (weighted average) room color.
  final Map<String, double> weights;
  /// Item the plan is colored by; null = weighted overall.
  final String? colorBy;
  final ValueChanged<String?>? onColorBy;

  @override
  State<BulkPanel> createState() => _BulkPanelState();
}

class _BulkPanelState extends State<BulkPanel> {
  final _draft = <String, int>{};
  Priority? _priority;
  bool _priorityTouched = false;
  final _note = TextEditingController();

  @override
  void didUpdateWidget(BulkPanel old) {
    super.didUpdateWidget(old);
    if (old.rooms.map((r) => r.id).join() != widget.rooms.map((r) => r.id).join() || old.index.templateId != widget.index.templateId) {
      _reset();
    }
  }

  void _reset() {
    _draft.clear();
    _priority = null;
    _priorityTouched = false;
    _note.clear();
  }

  (bool mixed, int? value) _shared(String itemKey) {
    final vals = {for (final r in widget.rooms) widget.index.byRoom[r.id]?[itemKey]?.rating};
    return vals.length == 1 ? (false, vals.first) : (true, null);
  }

  List<TemplateItem> get _allItems => [for (final (_, its) in widget.items) ...its];

  int _share(String itemKey) {
    final total = _allItems.fold<double>(0, (s, i) => s + (widget.weights[i.itemKey] ?? 1));
    return total <= 0 ? 0 : (100 * (widget.weights[itemKey] ?? 1) / total).round();
  }

  /// "Color the plan by" chips: overall, or one condition.
  Widget _colorByChips(BuildContext context) {
    final cb = widget.onColorBy;
    if (cb == null) return const SizedBox.shrink();
    Widget chip(String label, String? key) {
      final on = widget.colorBy == key;
      return Semantics(
        button: true,
        selected: on,
        child: GestureDetector(
          onTap: () => cb(key),
          child: Container(
            constraints: const BoxConstraints(minHeight: 32),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
            decoration: BoxDecoration(
              color: on ? CupertinoColors.activeBlue : CupertinoColors.tertiarySystemFill.resolveFrom(context),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(label, style: TextStyle(fontSize: 13, color: on ? CupertinoColors.white : null, fontWeight: on ? FontWeight.w600 : null)),
          ),
        ),
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Color the plan by', style: TextStyle(fontSize: 13, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
      const SizedBox(height: 6),
      Wrap(spacing: 6, runSpacing: 6, children: [
        chip('Overall (weighted)', null),
        for (final i in _allItems) chip(i.name, i.itemKey),
      ]),
    ]);
  }

  int get _changes => _draft.length + (_priorityTouched ? 1 : 0) + (_note.text.trim().isEmpty ? 0 : 1);

  @override
  Widget build(BuildContext context) {
    final rooms = widget.rooms;
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    if (rooms.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(CupertinoIcons.hand_point_right, size: 44, color: secondary),
            const SizedBox(height: 10),
            const Text('No rooms selected', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text('Tap rooms on the plan, draw a lasso, or pick a room type or unit to select several at once.', textAlign: TextAlign.center, style: TextStyle(color: secondary)),
            const SizedBox(height: 20),
            _colorByChips(context),
          ]),
        ),
      );
    }
    final one = rooms.length == 1 ? rooms.first : null;
    return Column(children: [
      Expanded(
        child: ListView(keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, padding: const EdgeInsets.fromLTRB(16, 14, 16, 16), children: [
          if (one != null) ...[
            Text('${one.number} · Room ID ${one.sourceRoomId}', style: TextStyle(fontSize: 13, color: secondary)),
            Text(one.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            _overall(context, one),
            if (widget.surveyId != null) ...[
              const SizedBox(height: 10),
              PhotoStrip(surveyId: widget.surveyId!, room: one, templateId: widget.index.templateId, items: _allItems, locked: widget.locked),
            ],
            if (widget.surveyId != null)
              RoomNotesPreview(surveyId: widget.surveyId!, roomId: one.id, labels: {for (final i in _allItems) i.itemKey: i.name}),
            CupertinoButton(padding: EdgeInsets.zero, onPressed: () => widget.onOpenRoom(one), child: const Text('Open room checklist')),
          ] else ...[
            Text('Bulk update', style: TextStyle(fontSize: 13, color: secondary)),
            Text('${rooms.length} rooms selected', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final r in rooms.take(60))
                Semantics(
                  button: true,
                  label: 'Remove ${r.number} from selection',
                  child: GestureDetector(
                    onTap: () => widget.onRemove(r),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: CupertinoColors.tertiarySystemFill.resolveFrom(context), borderRadius: BorderRadius.circular(6)),
                      child: Text('${r.number} ✕', style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                ),
              if (rooms.length > 60) Text('+${rooms.length - 60} more', style: TextStyle(fontSize: 12, color: secondary)),
            ]),
          ],
          if (widget.locked)
            const Padding(padding: EdgeInsets.only(top: 12), child: Text('This survey is approved and locked.', style: TextStyle(color: CupertinoColors.systemOrange))),
          const SizedBox(height: 12),
          _colorByChips(context),
          const SizedBox(height: 12),
          Text("Values you don't touch stay as they are.", style: TextStyle(fontSize: 13, color: secondary)),
          for (final (cat, items) in widget.items) ...[
            Padding(padding: const EdgeInsets.only(top: 14, bottom: 2), child: Text(cat.name.toUpperCase(), style: TextStyle(fontSize: 12, color: secondary))),
            for (final it in items) _itemRow(context, it),
          ],
          const SizedBox(height: 14),
          Text('Priority', style: TextStyle(fontSize: 13, color: secondary)),
          const SizedBox(height: 6),
          CupertinoSlidingSegmentedControl<int>(
            groupValue: _priorityTouched ? (_priority?.index ?? -1) : null,
            children: {
              -1: const Text('None'),
              for (final p in Priority.values) p.index: Text(p.label),
            },
            onValueChanged: widget.locked ? (_) {} : (v) => setState(() {
              _priorityTouched = true;
              _priority = v == null || v < 0 ? null : Priority.values[v];
            }),
          ),
          const SizedBox(height: 14),
          Text(rooms.length > 1 ? 'Add a note to every selected room' : 'Add a note', style: TextStyle(fontSize: 13, color: secondary)),
          const SizedBox(height: 6),
          CupertinoTextField(controller: _note, onTapOutside: (_) => hideKeyboard(), textInputAction: TextInputAction.done, onSubmitted: (_) => hideKeyboard(), minLines: 2, maxLines: 5, suffix: DictationButton(controller: _note, onChanged: (_) => setState(() {})), placeholder: 'Saved with your name and time; earlier notes stay', onChanged: (_) => setState(() {})),
          const SizedBox(height: 10),
          Text('Rating and priority changes can be undone. Notes go into each room\'s notes log.', style: TextStyle(fontSize: 12, color: secondary)),
        ]),
      ),
      Container(height: 0.5, color: CupertinoColors.separator.resolveFrom(context)),
      SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            CupertinoButton(onPressed: () => _changes > 0 ? setState(_reset) : widget.onDone, child: Text(_changes > 0 ? 'Reset' : 'Done')),
            const SizedBox(width: 8),
            Expanded(
              child: CupertinoButton.filled(
                onPressed: _changes == 0 || widget.locked ? null : _apply,
                child: Text(_changes == 0 ? 'Apply' : 'Apply $_changes change${_changes == 1 ? '' : 's'} to ${rooms.length} room${rooms.length == 1 ? '' : 's'}'),
              ),
            ),
          ]),
        ),
      ),
    ]);
  }

  Widget _itemRow(BuildContext context, TemplateItem it) {
    final (mixed, value) = _shared(it.itemKey);
    final d = _draft[it.itemKey];
    final status = d != null
        ? Text('Will set ${ratingLabel(d)} on ${widget.rooms.length} room${widget.rooms.length == 1 ? '' : 's'}', style: const TextStyle(fontSize: 12, color: CupertinoColors.activeBlue, fontWeight: FontWeight.w600))
        : mixed
            ? const Text('Mixed values', style: TextStyle(fontSize: 12, color: CupertinoColors.systemOrange, fontWeight: FontWeight.w600))
            : Text(ratingLabel(value), style: TextStyle(fontSize: 12, color: CupertinoColors.secondaryLabel.resolveFrom(context)));
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          // The item name also toggles "color the plan by this".
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onColorBy == null ? null : () => widget.onColorBy!(widget.colorBy == it.itemKey ? null : it.itemKey),
              child: Text(it.name,
                  style: TextStyle(fontWeight: FontWeight.w600, color: widget.colorBy == it.itemKey ? CupertinoColors.activeBlue : null)),
            ),
          ),
          Text([if (it.uniformat != null) 'UNIFORMAT ${it.uniformat}', 'weight ${_share(it.itemKey)}%'].join(' · '),
              style: TextStyle(fontSize: 11, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
        ]),
        if (widget.onColorBy != null)
          CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(0, 28),
            onPressed: () => widget.onColorBy!(widget.colorBy == it.itemKey ? null : it.itemKey),
            child: Text(widget.colorBy == it.itemKey ? 'Coloring the plan by this' : 'Color plan by this',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: widget.colorBy == it.itemKey ? CupertinoColors.secondaryLabel.resolveFrom(context) : CupertinoColors.activeBlue)),
          ),
        status,
        const SizedBox(height: 6),
        RatingControl(
          value: value,
          mixed: mixed,
          pending: d,
          onChanged: widget.locked ? (_) {} : (v) => setState(() => d == v ? _draft.remove(it.itemKey) : _draft[it.itemKey] = v),
        ),
      ]),
    );
    if (widget.colorBy != it.itemKey) return row;
    // The component the plan is colored by gets a light blue band, edge to edge.
    return Stack(clipBehavior: Clip.none, children: [
      Positioned(
        left: -16,
        right: -16,
        top: 0,
        bottom: 0,
        child: ColoredBox(color: CupertinoColors.activeBlue.resolveFrom(context).withValues(alpha: .12)),
      ),
      row,
    ]);
  }

  /// Single room: exact weighted average and the rating it rounds to.
  Widget _overall(BuildContext context, Room room) {
    final keys = [for (final i in _allItems) i.itemKey];
    final avg = widget.index.average(room.id, keys, weights: widget.weights);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    final crit = widget.index.hasCritical(room.id, keys);
    final r = avg == null || avg <= 0 ? null : roundRating(avg);
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: CupertinoColors.tertiarySystemFill.resolveFrom(context), borderRadius: BorderRadius.circular(10)),
      child: Row(children: [
        if (r != null) ...[
          Container(
            width: 28, height: 28, alignment: Alignment.center,
            decoration: BoxDecoration(shape: BoxShape.circle, color: ratingColor(r)),
            child: Text('$r', style: TextStyle(fontWeight: FontWeight.w700, color: onRating(r))),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Text(
            avg == null
                ? 'Not surveyed yet'
                : avg < 0
                    ? 'Overall shows once every item is rated'
                    : avg == 0
                        ? 'All items N/A'
                        : 'Overall ${avg.toStringAsFixed(1)} → ${ratingLabel(r)} (weighted)${crit ? ' · has a Critical item' : ''}',
            style: TextStyle(fontSize: 13, color: avg == null || avg <= 0 ? secondary : null),
          ),
        ),
      ]),
    );
  }

  Future<void> _apply() async {
    final patches = <String, ObservationPatch>{};
    final keys = {for (final (_, items) in widget.items) for (final i in items) i.itemKey};
    final note = _note.text.trim();
    for (final k in keys) {
      final rating = _draft[k];
      // Priority rides on the first item so it is stored once per room.
      final carry = k == keys.first;
      final p = ObservationPatch(
        rating: rating,
        priority: carry && _priorityTouched ? (_priority?.code ?? '') : null,
      );
      if (!p.isEmpty) patches[k] = p;
    }
    await widget.onApply(patches, note);
    if (mounted) setState(_reset);
  }
}
