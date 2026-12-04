import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/db.dart';
import '../../data/notes.dart';
import '../../providers.dart';
import '../../ui/dictation_button.dart';

/// Makes sure new notes carry a name. Asks once per user and device when the
/// account has none (e.g. local-only mode). Returns false if cancelled.
Future<bool> ensureAuthorName(BuildContext context, NotesRepo repo) async {
  final name = await repo.authorName();
  if (name != null && name.trim().isNotEmpty) return true;
  if (!context.mounted) return false;
  final ctrl = TextEditingController();
  final ok = await showCupertinoDialog<bool>(
    context: context,
    builder: (c) => CupertinoAlertDialog(
      title: const Text('Your name'),
      content: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Column(children: [
          const Text('Shown with each note you add.'),
          const SizedBox(height: 8),
          CupertinoTextField(controller: ctrl, placeholder: 'First and last name', autofocus: true, textCapitalization: TextCapitalization.words),
        ]),
      ),
      actions: [
        CupertinoDialogAction(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
        CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(c, true), child: const Text('Save')),
      ],
    ),
  );
  if (ok != true || ctrl.text.trim().isEmpty) return false;
  await repo.setAuthorName(ctrl.text);
  return true;
}

/// The log: oldest first, each entry with author and time. Your own entries
/// can be removed. [labels] optionally names the item each entry is about.
class NoteList extends ConsumerWidget {
  const NoteList({super.key, required this.notes, this.labels = const {}, this.readOnly = false});
  final List<NoteEntry> notes;
  final Map<String, String> labels; // itemKey -> item name
  final bool readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(notesRepoProvider);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final n in notes)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  [if (n.itemKey != null && labels[n.itemKey] != null) labels[n.itemKey]!, noteStamp(n)].join(' · '),
                  style: TextStyle(fontSize: 12, color: secondary),
                ),
                Text(n.body),
              ]),
            ),
            if (!readOnly && repo.canRemove(n))
              CupertinoButton(
                padding: const EdgeInsets.only(left: 8),
                minimumSize: const Size(32, 32),
                onPressed: () => _confirmRemove(context, repo, n),
                child: Icon(CupertinoIcons.trash, size: 18, semanticLabel: 'Remove note', color: secondary),
              ),
          ]),
        ),
    ]);
  }

  Future<void> _confirmRemove(BuildContext context, NotesRepo repo, NoteEntry n) async {
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (c) => CupertinoAlertDialog(
        title: const Text('Remove this note?'),
        content: const Text('It is hidden everywhere but kept in the change history.'),
        actions: [
          CupertinoDialogAction(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          CupertinoDialogAction(isDestructiveAction: true, onPressed: () => Navigator.pop(c, true), child: const Text('Remove')),
        ],
      ),
    );
    if (ok == true) await repo.remove(n);
  }
}

/// Text box with dictation and an Add button. Nothing is saved until Add
/// (or the keyboard's Done) is pressed; then the box clears for the next note.
class NoteComposer extends ConsumerStatefulWidget {
  const NoteComposer({super.key, required this.onAdd, this.placeholder = 'Add a note', this.highlight = false, this.enabled = true});
  final Future<void> Function(String body) onAdd;
  final String placeholder;
  final bool highlight;
  final bool enabled;
  @override
  ConsumerState<NoteComposer> createState() => _NoteComposerState();
}

class _NoteComposerState extends ConsumerState<NoteComposer> {
  final _ctrl = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final text = _ctrl.text.trim();
    hideKeyboard();
    if (text.isEmpty || _busy) return;
    if (!await ensureAuthorName(context, ref.read(notesRepoProvider))) return;
    setState(() => _busy = true);
    try {
      await widget.onAdd(text);
      _ctrl.clear();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final empty = _ctrl.text.trim().isEmpty;
    return Row(children: [
      Expanded(
        child: CupertinoTextField(
          controller: _ctrl,
          enabled: widget.enabled,
          minLines: 1,
          maxLines: 4,
          onTapOutside: (_) => hideKeyboard(),
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _add(),
          placeholder: widget.placeholder,
          placeholderStyle: TextStyle(color: widget.highlight ? CupertinoColors.systemOrange : CupertinoColors.placeholderText.resolveFrom(context)),
          prefix: const Padding(padding: EdgeInsets.only(left: 8), child: Icon(CupertinoIcons.text_bubble, size: 18)),
          suffix: DictationButton(controller: _ctrl, onChanged: (_) => setState(() {})),
          onChanged: (_) => setState(() {}),
        ),
      ),
      CupertinoButton(
        padding: const EdgeInsets.only(left: 10),
        minimumSize: const Size(44, 44),
        onPressed: empty || _busy || !widget.enabled ? null : _add,
        child: const Text('Add'),
      ),
    ]);
  }
}

/// Read-only log for one room (whole-room and item notes), for the side panel.
class RoomNotesPreview extends ConsumerWidget {
  const RoomNotesPreview({super.key, required this.surveyId, required this.roomId, this.labels = const {}});
  final String surveyId;
  final String roomId;
  final Map<String, String> labels;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return StreamBuilder<List<NoteEntry>>(
      stream: ref.watch(notesRepoProvider).watchRoom(surveyId, roomId),
      builder: (context, snap) {
        final notes = snap.data ?? const <NoteEntry>[];
        if (notes.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('NOTES (${notes.length})', style: TextStyle(fontSize: 12, color: secondary)),
            const SizedBox(height: 4),
            NoteList(notes: notes, labels: labels),
          ]),
        );
      },
    );
  }
}
