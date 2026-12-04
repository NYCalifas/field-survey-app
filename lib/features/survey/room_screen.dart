import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/db.dart';
import '../../data/repository.dart';
import '../../providers.dart';
import '../../ui/colors.dart';
import '../../ui/rating_control.dart';
import '../../ui/sync_badge.dart';
import 'notes_widgets.dart';
import 'photo_strip.dart';

/// One room's checklist: every template that applies to it, grouped by
/// category, each item a rating row. Every tap saves locally at once.
class RoomScreen extends ConsumerStatefulWidget {
  const RoomScreen({super.key, required this.roomId, required this.surveyId, this.projectId});
  final String roomId;
  final String surveyId;
  final String? projectId;
  @override
  ConsumerState<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends ConsumerState<RoomScreen> {
  Room? _room;
  List<(Template, List<(TemplateCategory, List<TemplateItem>)>)> _sections = const [];
  Map<String, Observation> _obs = const {}; // templateId|itemKey -> obs
  List<NoteEntry> _roomNotes = const []; // whole-room notes
  Map<String, List<NoteEntry>> _itemNotes = const {}; // templateId|itemKey -> log
  StreamSubscription? _sub, _notesSub;

  @override
  void initState() {
    super.initState();
    activeScale.addListener(_onScale);
    _load();
  }

  void _onScale() => setState(() {});

  Future<void> _load() async {
    final db = ref.read(dbProvider), repo = ref.read(repoProvider);
    final room = await (db.select(db.rooms)..where((r) => r.id.equals(widget.roomId))).getSingle();
    final scope = widget.projectId == null ? null : await ref.read(projectServiceProvider).resolve(widget.projectId!);
    final role = ref.read(sessionProvider).role;
    final List<Template> templates;
    if (scope != null) {
      templates = (await repo.publishedTemplates(includeOptional: true, includeArchived: true)).where((t) => scope.visibleTo(t.templateKey, role)).toList();
    } else {
      final keys = await repo.templateKeysForRoom(room);
      templates = (await repo.publishedTemplates()).where((t) => keys.isEmpty || keys.contains(t.templateKey)).toList();
    }
    final sections = <(Template, List<(TemplateCategory, List<TemplateItem>)>)>[];
    for (final t in templates) {
      final cats = await repo.templateItems(t.id);
      sections.add((t, [
        for (final (c, its) in cats)
          if (scope == null || its.any((i) => scope.includesItem(t.templateKey, i.itemKey)))
            (c, scope == null ? its : its.where((i) => scope.includesItem(t.templateKey, i.itemKey)).toList()),
      ]));
    }
    _sub = repo.watchObservations(widget.surveyId).listen((all) => setState(() {
          _obs = {for (final o in all.where((o) => o.locationId == widget.roomId)) '${o.templateId}|${o.itemKey}': o};
        }));
    _notesSub = ref.read(notesRepoProvider).watchRoom(widget.surveyId, widget.roomId).listen((all) {
      final byItem = <String, List<NoteEntry>>{};
      for (final n in all.where((n) => n.itemKey != null)) {
        byItem.putIfAbsent('${n.templateId}|${n.itemKey}', () => []).add(n);
      }
      setState(() {
        _roomNotes = [for (final n in all) if (n.itemKey == null) n];
        _itemNotes = byItem;
      });
    });
    setState(() {
      _room = room;
      _sections = sections;
    });
  }

  @override
  void dispose() {
    activeScale.removeListener(_onScale);
    _sub?.cancel();
    _notesSub?.cancel();
    super.dispose();
  }

  Future<void> _set(Template t, String itemKey, ObservationPatch p) => ref.read(repoProvider).bulkUpdate(
      surveyId: widget.surveyId, templateId: t.id, roomIds: [widget.roomId], patchesByItem: {itemKey: p});

  Future<void> _addNote(String body, {Template? t, String? itemKey}) => ref
      .read(notesRepoProvider)
      .add(surveyId: widget.surveyId, roomIds: [widget.roomId], body: body, templateId: t?.id, itemKey: itemKey);

  Future<void> _rateAllGood(Template t, List<TemplateItem> items) => ref.read(repoProvider).bulkUpdate(
        surveyId: widget.surveyId,
        templateId: t.id,
        roomIds: [widget.roomId],
        patchesByItem: {for (final i in items) if (_obs['${t.id}|${i.itemKey}']?.rating == null) i.itemKey: const ObservationPatch(rating: 4)},
      );

  @override
  Widget build(BuildContext context) {
    final room = _room;
    if (room == null) return const CupertinoPageScaffold(child: Center(child: CupertinoActivityIndicator()));
    final total = _sections.fold<int>(0, (n, s) => n + s.$2.fold<int>(0, (m, c) => m + c.$2.length));
    final rated = _obs.values.where((o) => o.rating != null).length;
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('${room.number} · ${room.name}'),
        trailing: const ConnectionBadge(),
      ),
      child: SafeArea(
        child: ListView(keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, padding: const EdgeInsets.only(bottom: 32), children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(room.name, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700, letterSpacing: -.5)),
              Text('$rated of $total rated · ${room.roomType ?? ''} · ${room.areaNsf?.round() ?? '–'} NSF · Room ID ${room.sourceRoomId}', style: TextStyle(color: secondary)),
              CupertinoButton(padding: EdgeInsets.zero, onPressed: () => _flagData(room), child: const Text('Report wrong room data')),
              if (_sections.isNotEmpty)
                PhotoStrip(
                  surveyId: widget.surveyId,
                  room: room,
                  templateId: _sections.first.$1.id,
                  items: [for (final (_, cats) in _sections) for (final (_, its) in cats) ...its],
                ),
            ]),
          ),
          CupertinoListSection.insetGrouped(
            header: const Text('Room notes'),
            footer: const Text('Each note is saved with your name and the time. Notes add up; nothing is replaced.'),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  NoteList(notes: _roomNotes),
                  NoteComposer(placeholder: 'Add a note about the whole room', onAdd: (b) => _addNote(b)),
                ]),
              ),
            ],
          ),
          for (final (t, cats) in _sections) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 12, 0),
              child: Row(children: [
                Expanded(child: Text(t.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700))),
                CupertinoButton(onPressed: () => _rateAllGood(t, [for (final c in cats) ...c.$2]), child: const Text('Rate unrated Good')),
              ]),
            ),
            for (final (cat, items) in cats)
              CupertinoListSection.insetGrouped(
                header: Text(cat.name),
                children: [
                  for (final it in items)
                    _ItemRow(
                      item: it,
                      obs: _obs['${t.id}|${it.itemKey}'],
                      notes: _itemNotes['${t.id}|${it.itemKey}'] ?? const [],
                      onPatch: (p) => _set(t, it.itemKey, p),
                      onAddNote: (b) => _addNote(b, t: t, itemKey: it.itemKey),
                    ),
                ],
              ),
          ],
        ]),
      ),
    );
  }

  Future<void> _flagData(Room room) async {
    final ctrl = TextEditingController();
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (c) => CupertinoAlertDialog(
        title: const Text('Report wrong room data'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: CupertinoTextField(controller: ctrl, placeholder: 'e.g. Name should be "Clean Utility"', maxLines: 3),
        ),
        actions: [
          CupertinoDialogAction(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(c, true), child: const Text('Send to admin')),
        ],
      ),
    );
    if (ok != true || ctrl.text.trim().isEmpty) return;
    final db = ref.read(dbProvider), s = ref.read(sessionProvider);
    await db.into(db.changeRequests).insert(ChangeRequestsCompanion.insert(
        id: const Uuid().v4(), orgId: s.orgId, roomId: room.id, field: 'general', currentValue: Value('${room.number} ${room.name}'),
        proposedValue: ctrl.text.trim(), requestedBy: s.userId, dirty: const Value(true)));
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({required this.item, required this.obs, required this.notes, required this.onPatch, required this.onAddNote});
  final TemplateItem item;
  final Observation? obs;
  final List<NoteEntry> notes;
  final Future<void> Function(ObservationPatch) onPatch;
  final Future<void> Function(String) onAddNote;

  @override
  Widget build(BuildContext context) {
    final r = obs?.rating;
    final needsNote = r != null && r > 0 && r <= item.noteRequiredAtOrBelow && notes.isEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600))),
          if (item.uniformat != null) Text(item.uniformat!, style: TextStyle(fontSize: 11, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
        ]),
        const SizedBox(height: 8),
        RatingControl(value: r, onChanged: (v) => onPatch(ObservationPatch(rating: v))),
        const SizedBox(height: 8),
        if (notes.isNotEmpty) NoteList(notes: notes),
        NoteComposer(placeholder: needsNote ? 'Note required for Poor or Critical' : 'Add a note', highlight: needsNote, onAdd: onAddNote),
      ]),
    );
  }
}
