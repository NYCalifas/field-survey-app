import 'package:cupertino_ui/cupertino_ui.dart';

import '../../data/db.dart';
import '../../data/repository.dart';
import '../../domain/rating_scale.dart';
import '../../ui/colors.dart';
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
  });
  final List<Room> rooms;
  final List<(TemplateCategory, List<TemplateItem>)> items;
  final ObservationIndex index;
  final Future<void> Function(Map<String, ObservationPatch>) onApply;
  final ValueChanged<Room> onRemove;
  final ValueChanged<Room> onOpenRoom;
  final VoidCallback onDone;
  final bool locked;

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
          ]),
        ),
      );
    }
    final one = rooms.length == 1 ? rooms.first : null;
    return Column(children: [
      Expanded(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 14, 16, 16), children: [
          if (one != null) ...[
            Text('${one.number} · Room ID ${one.sourceRoomId}', style: TextStyle(fontSize: 13, color: secondary)),
            Text(one.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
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
          const SizedBox(height: 8),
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
          Text(rooms.length > 1 ? 'Note (added to every selected room)' : 'Note', style: TextStyle(fontSize: 13, color: secondary)),
          const SizedBox(height: 6),
          CupertinoTextField(controller: _note, minLines: 2, maxLines: 5, placeholder: rooms.length > 1 ? 'Leave blank to keep existing notes' : 'Add a note', onChanged: (_) => setState(() {})),
          const SizedBox(height: 10),
          Text('Every bulk change is logged per room and can be undone.', style: TextStyle(fontSize: 12, color: secondary)),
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(it.name, style: const TextStyle(fontWeight: FontWeight.w600))),
          if (it.uniformat != null) Text('UNIFORMAT ${it.uniformat}', style: TextStyle(fontSize: 11, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
        ]),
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
  }

  Future<void> _apply() async {
    final patches = <String, ObservationPatch>{};
    final keys = {for (final (_, items) in widget.items) for (final i in items) i.itemKey};
    final note = _note.text.trim();
    for (final k in keys) {
      final rating = _draft[k];
      // Priority and note ride on the first item so they are stored once per room.
      final carry = k == keys.first;
      final p = ObservationPatch(
        rating: rating,
        priority: carry && _priorityTouched ? (_priority?.code ?? '') : null,
        note: carry && note.isNotEmpty ? note : null,
        appendNote: widget.rooms.length > 1,
      );
      if (!p.isEmpty) patches[k] = p;
    }
    await widget.onApply(patches);
    if (mounted) setState(_reset);
  }
}
