import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/template_repo.dart';
import '../../providers.dart';
import '../../ui/colors.dart';

/// Admin: every assessment type the organisation uses, with its versions.
class TemplatesScreen extends ConsumerWidget {
  const TemplatesScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(templateRepoProvider);
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Templates'),
        trailing: repo.canEdit
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const TemplateEditorScreen())),
                child: const Icon(CupertinoIcons.add, semanticLabel: 'New template'),
              )
            : null,
      ),
      child: SafeArea(
        child: StreamBuilder<List<TemplateSummary>>(
          stream: repo.watchAll(),
          builder: (context, snap) => ListView(
            children: [
              for (final archived in [false, true])
                if (!archived || (snap.data ?? const <TemplateSummary>[]).any((t) => t.archived))
                  CupertinoListSection.insetGrouped(
                    header: archived ? const Text('Archived') : null,
                    footer: archived
                        ? const Text('Hidden from new projects. Open one to restore it.')
                        : const Text(
                            'A template is any kind of assessment: building condition, furniture, signage, infection control, ADA and so on. Publishing a change makes a new version; surveys already started keep their ratings.',
                          ),
                    children: [
                      for (final t in (snap.data ?? const <TemplateSummary>[]).where((t) => t.archived == archived))
                        CupertinoListTile(
                          title: Text(t.latest.name),
                          subtitle: Text(
                            [
                              t.latest.discipline,
                              if (t.publishedVersion != null) 'v${t.publishedVersion} published',
                              if (t.hasDraft) 'draft v${t.latest.version}',
                              if (t.latest.optionalPack) 'optional pack',
                            ].join(' · '),
                          ),
                          trailing: const CupertinoListTileChevron(),
                          onTap: () => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => TemplateEditorScreen(templateId: t.latest.id))),
                        ),
                      if (!archived && !(snap.data ?? const <TemplateSummary>[]).any((t) => !t.archived))
                        const CupertinoListTile(title: Text('No templates yet')),
                    ],
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class TemplateEditorScreen extends ConsumerStatefulWidget {
  const TemplateEditorScreen({super.key, this.templateId});
  final String? templateId;
  @override
  ConsumerState<TemplateEditorScreen> createState() => _TemplateEditorScreenState();
}

class _TemplateEditorScreenState extends ConsumerState<TemplateEditorScreen> {
  TemplateDraft? _d;
  final _name = TextEditingController();
  final _discipline = TextEditingController();
  bool _published = false;
  bool _archived = false;
  TemplateUsage? _usage;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(templateRepoProvider);
    TemplateDraft d;
    if (widget.templateId == null) {
      d = TemplateDraft(
        name: '',
        discipline: '',
        categories: [CategoryDraft(name: 'General')],
      );
    } else {
      d = await repo.load(widget.templateId!);
      final db = ref.read(dbProvider);
      final row = await (db.select(db.templates)..where((t) => t.id.equals(widget.templateId!))).getSingle();
      _published = row.published;
      _archived = row.retired;
      _usage = await repo.usage(row.templateKey);
    }
    _name.text = d.name;
    _discipline.text = d.discipline;
    setState(() => _d = d);
  }

  @override
  Widget build(BuildContext context) {
    final d = _d;
    if (d == null) return const CupertinoPageScaffold(child: Center(child: CupertinoActivityIndicator()));
    final canEdit = ref.read(templateRepoProvider).canEdit;
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(widget.templateId == null ? 'New template' : d.name),
        // Cancel discards unsaved edits and returns to the template list.
        leading: CupertinoButton(padding: EdgeInsets.zero, onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            if (_published)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: Text('This version is published. Saving creates the next version as a draft.', style: TextStyle(color: secondary)),
              ),
            CupertinoListSection.insetGrouped(
              header: const Text('Template'),
              children: [
                CupertinoTextFormFieldRow(controller: _name, prefix: const Text('Name'), placeholder: 'e.g. Signage and wayfinding', enabled: canEdit),
                CupertinoTextFormFieldRow(
                  controller: _discipline,
                  prefix: const Text('Type'),
                  placeholder: 'e.g. Signage, Infection control, ADA',
                  enabled: canEdit,
                ),
                CupertinoListTile(
                  title: const Text('Optional pack'),
                  subtitle: const Text('Hidden from the default list; added to projects on purpose'),
                  trailing: CupertinoSwitch(value: d.optionalPack, onChanged: canEdit ? (v) => setState(() => d.optionalPack = v) : null),
                ),
              ],
            ),
            for (var ci = 0; ci < d.categories.length; ci++) _category(d, ci, canEdit),
            if (canEdit)
              CupertinoButton(
                onPressed: _addCategory,
                child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(CupertinoIcons.add_circled), SizedBox(width: 6), Text('Add category')]),
              ),
            CupertinoListSection.insetGrouped(
              header: const Text('Rating scale'),
              footer: const Text('Every template uses the shared scale so reports compare like with like.'),
              children: [
                for (final v in activeScale.value.values)
                  CupertinoListTile(
                    leading: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(color: ratingColor(v.value), shape: BoxShape.circle),
                    ),
                    title: Text(v.excluded ? v.label : '${v.value} ${v.label}'),
                    subtitle: Text(v.meaning),
                  ),
              ],
            ),
            if (canEdit)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoButton.filled(onPressed: _busy ? null : () => _save(publish: true), child: const Text('Publish')),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoButton(onPressed: _busy ? null : () => _save(publish: false), child: const Text('Save draft')),
                    ),
                    if (widget.templateId != null && !_published && !(_usage?.unused ?? false))
                      CupertinoButton(
                        onPressed: _busy ? null : _discard,
                        child: const Text('Discard draft', style: TextStyle(color: CupertinoColors.systemRed)),
                      ),
                    if (_usage != null) ...[
                      const SizedBox(height: 8),
                      if (_usage!.unused)
                        CupertinoButton(
                          onPressed: _busy ? null : _delete,
                          child: const Text('Delete template', style: TextStyle(color: CupertinoColors.systemRed)),
                        )
                      else
                        CupertinoButton(
                          onPressed: _busy ? null : _toggleArchive,
                          child: Text(
                            _archived ? 'Restore template' : 'Archive template',
                            style: TextStyle(color: _archived ? null : CupertinoColors.systemRed),
                          ),
                        ),
                      Text(
                        _usage!.unused
                            ? 'Never used, so it can be deleted.'
                            : 'Used in ${_usage!.projects} project${_usage!.projects == 1 ? '' : 's'} with ${_usage!.observations} rating${_usage!.observations == 1 ? '' : 's'}. '
                                  'Archiving hides it from new projects; existing ratings, projects and reports keep it.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: secondary),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _category(TemplateDraft d, int ci, bool canEdit) {
    final c = d.categories[ci];
    return CupertinoListSection.insetGrouped(
      header: Row(
        children: [
          Expanded(child: Text(c.name)),
          if (canEdit) ...[
            CupertinoButton(
              padding: EdgeInsets.zero,
              minimumSize: const Size(36, 36),
              onPressed: () => _renameCategory(c),
              child: const Icon(CupertinoIcons.pencil, size: 18, semanticLabel: 'Rename category'),
            ),
            CupertinoButton(
              padding: EdgeInsets.zero,
              minimumSize: const Size(36, 36),
              onPressed: () => setState(() => d.categories.removeAt(ci)),
              child: const Icon(CupertinoIcons.trash, size: 18, color: CupertinoColors.systemRed, semanticLabel: 'Delete category'),
            ),
          ],
        ],
      ),
      children: [
        for (var ii = 0; ii < c.items.length; ii++)
          CupertinoListTile(
            title: Text(c.items[ii].name),
            subtitle: Text(
              [
                if (c.items[ii].code != null && c.items[ii].code!.isNotEmpty) c.items[ii].code!,
                'note required at ${c.items[ii].noteAtOrBelow == 0 ? 'no rating' : '${c.items[ii].noteAtOrBelow} or worse'}',
                'weight ${_fmt(c.items[ii].weight)} (${_share(c.items[ii])}% of overall)',
              ].join(' · '),
            ),
            trailing: canEdit
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (ii > 0)
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(36, 36),
                          onPressed: () => setState(() => c.items.insert(ii - 1, c.items.removeAt(ii))),
                          child: const Icon(CupertinoIcons.arrow_up, size: 18, semanticLabel: 'Move up'),
                        ),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(36, 36),
                        onPressed: () => setState(() => c.items.removeAt(ii)),
                        child: const Icon(CupertinoIcons.minus_circle, size: 20, color: CupertinoColors.systemRed, semanticLabel: 'Delete item'),
                      ),
                    ],
                  )
                : null,
            onTap: canEdit ? () => _editItem(c, c.items[ii]) : null,
          ),
        if (canEdit) CupertinoListTile(leading: const Icon(CupertinoIcons.add), title: const Text('Add item'), onTap: () => _editItem(c, null)),
      ],
    );
  }

  static String _fmt(double w) => w == w.roundToDouble() ? w.toInt().toString() : w.toString();

  /// Share of the room's overall rating, across all items in the template.
  int _share(ItemDraft it) {
    final total = _d!.categories.expand((c) => c.items).fold<double>(0, (s, i) => s + i.weight);
    return total <= 0 ? 0 : (100 * it.weight / total).round();
  }

  Future<void> _addCategory() async {
    final name = await _prompt('New category', 'e.g. Walls, Signs, Hand hygiene', '');
    if (name != null && name.isNotEmpty) setState(() => _d!.categories.add(CategoryDraft(name: name)));
  }

  Future<void> _renameCategory(CategoryDraft c) async {
    final name = await _prompt('Rename category', '', c.name);
    if (name != null && name.isNotEmpty) setState(() => c.name = name);
  }

  Future<void> _editItem(CategoryDraft c, ItemDraft? existing) async {
    final name = TextEditingController(text: existing?.name);
    final code = TextEditingController(text: existing?.code);
    final help = TextEditingController(text: existing?.help);
    var noteAt = existing?.noteAtOrBelow ?? 2;
    final weight = TextEditingController(text: _fmt(existing?.weight ?? 1));
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => CupertinoAlertDialog(
          title: Text(existing == null ? 'Add item' : 'Edit item'),
          content: Column(
            children: [
              const SizedBox(height: 8),
              CupertinoTextField(controller: name, placeholder: 'Item name'),
              const SizedBox(height: 6),
              CupertinoTextField(controller: code, placeholder: 'Code (UNIFORMAT or your own)'),
              const SizedBox(height: 6),
              CupertinoTextField(controller: help, placeholder: 'Help text for surveyors', maxLines: 2),
              const SizedBox(height: 8),
              const Text('Note or photo required at'),
              const SizedBox(height: 4),
              CupertinoSlidingSegmentedControl<int>(
                groupValue: noteAt,
                children: const {0: Text('Never'), 1: Text('1'), 2: Text('≤2'), 3: Text('≤3')},
                onValueChanged: (v) => setLocal(() => noteAt = v ?? noteAt),
              ),
              const SizedBox(height: 8),
              const Text('Weight in the overall room rating'),
              const SizedBox(height: 4),
              CupertinoTextField(controller: weight, placeholder: '1', keyboardType: const TextInputType.numberWithOptions(decimal: true)),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(ctx, true), child: const Text('Done')),
          ],
        ),
      ),
    );
    if (ok != true || name.text.trim().isEmpty) return;
    final w = (double.tryParse(weight.text.trim()) ?? 1).clamp(0, 1000).toDouble();
    setState(() {
      if (existing == null) {
        c.items.add(ItemDraft(name: name.text.trim(), code: code.text, help: help.text, noteAtOrBelow: noteAt, weight: w));
      } else {
        existing
          ..name = name.text.trim()
          ..code = code.text
          ..help = help.text
          ..noteAtOrBelow = noteAt
          ..weight = w;
      }
    });
  }

  Future<String?> _prompt(String title, String placeholder, String initial) {
    final ctrl = TextEditingController(text: initial);
    return showCupertinoDialog<String>(
      context: context,
      builder: (c) => CupertinoAlertDialog(
        title: Text(title),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: CupertinoTextField(controller: ctrl, placeholder: placeholder, autofocus: true),
        ),
        actions: [
          CupertinoDialogAction(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
          CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(c, ctrl.text.trim()), child: const Text('OK')),
        ],
      ),
    );
  }

  Future<void> _save({required bool publish}) async {
    final d = _d!
      ..name = _name.text
      ..discipline = _discipline.text;
    setState(() => _busy = true);
    try {
      final repo = ref.read(templateRepoProvider);
      final id = await repo.saveDraft(d);
      if (publish) await repo.publish(id);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        await showCupertinoDialog(
          context: context,
          builder: (c) => CupertinoAlertDialog(
            title: Text('$e'.replaceFirst(RegExp(r'^\w+(Error|Exception)[^:]*: '), '')),
            actions: [CupertinoDialogAction(onPressed: () => Navigator.pop(c), child: const Text('OK'))],
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool> _confirm(String title, String body, String action) async =>
      await showCupertinoDialog<bool>(
        context: context,
        builder: (c) => CupertinoAlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
            CupertinoDialogAction(isDestructiveAction: true, onPressed: () => Navigator.pop(c, true), child: Text(action)),
          ],
        ),
      ) ??
      false;

  Future<void> _delete() async {
    if (!await _confirm('Delete "${_d!.name}"?', 'It was never used. This removes it from every device.', 'Delete')) return;
    await ref.read(templateRepoProvider).deleteUnused(_d!.templateKey!);
    if (mounted) Navigator.pop(context);
  }

  Future<void> _toggleArchive() async {
    final ok = _archived ||
        await _confirm(
          'Archive "${_d!.name}"?',
          'It will no longer be offered for new projects. Ratings, projects and reports that use it stay as they are. You can restore it later.',
          'Archive',
        );
    if (!ok) return;
    await ref.read(templateRepoProvider).setArchived(_d!.templateKey!, !_archived);
    if (mounted) Navigator.pop(context);
  }

  Future<void> _discard() async {
    await ref.read(templateRepoProvider).discardDraft(widget.templateId!);
    if (mounted) Navigator.pop(context);
  }
}
