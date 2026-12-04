import 'dart:io';
import 'dart:typed_data';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/db.dart';
import '../../data/photos.dart';
import '../../providers.dart';
import '../../ui/dictation_button.dart';

/// Photos of one room. Shown only when a single room is selected.
class PhotoStrip extends ConsumerWidget {
  const PhotoStrip({super.key, required this.surveyId, required this.room, required this.templateId, required this.items, this.locked = false});
  final String surveyId;
  final Room room;
  final String templateId;
  final List<TemplateItem> items; // components a photo can be tagged to
  final bool locked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(photoRepoProvider);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return StreamBuilder<List<Photo>>(
      stream: repo.watchRoom(surveyId, room.id),
      builder: (context, snap) {
        final photos = snap.data ?? const <Photo>[];
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text('Photos${photos.isEmpty ? '' : ' (${photos.length})'}', style: TextStyle(fontSize: 13, color: secondary))),
            if (repo.canTake && !locked) ...[
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(44, 36),
                onPressed: () => _capture(context, ref, ImageSource.camera),
                child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(CupertinoIcons.camera, size: 20), SizedBox(width: 4), Text('Take photo')]),
              ),
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(44, 36),
                onPressed: () => _capture(context, ref, ImageSource.gallery),
                child: const Icon(CupertinoIcons.photo_on_rectangle, size: 20, semanticLabel: 'Add from library or file'),
              ),
            ],
          ]),
          if (photos.isNotEmpty)
            SizedBox(
              height: 76,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: photos.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, i) => _Thumb(photo: photos[i], onTap: () => _open(context, photos[i])),
              ),
            ),
          if (repo.canTake && !locked)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text("Don't photograph patients or patient information.", style: TextStyle(fontSize: 11, color: secondary)),
            ),
        ]);
      },
    );
  }

  Future<void> _capture(BuildContext context, WidgetRef ref, ImageSource source) async {
    final picker = ImagePicker();
    // Windows laptops have no camera capture here; fall back to choosing a file.
    final src = source == ImageSource.camera && !picker.supportsImageSource(ImageSource.camera) ? ImageSource.gallery : source;
    final x = await picker.pickImage(source: src, maxWidth: photoMaxSide * 2.0, maxHeight: photoMaxSide * 2.0, imageQuality: 92);
    if (x == null || !context.mounted) return;
    final bytes = await x.readAsBytes();
    if (!context.mounted) return;
    await Navigator.of(context, rootNavigator: true).push(CupertinoPageRoute(
      fullscreenDialog: true,
      builder: (_) => PhotoDetailScreen(surveyId: surveyId, room: room, templateId: templateId, items: items, newBytes: bytes),
    ));
  }

  void _open(BuildContext context, Photo p) => Navigator.of(context, rootNavigator: true).push(CupertinoPageRoute(
        builder: (_) => PhotoDetailScreen(surveyId: surveyId, room: room, templateId: templateId, items: items, photo: p, locked: locked),
      ));
}

class _Thumb extends ConsumerWidget {
  const _Thumb({required this.photo, required this.onTap});
  final Photo photo;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = photoFile(photo);
    return Semantics(
      button: true,
      label: 'Photo${photo.caption == null ? '' : ': ${photo.caption}'}',
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 76,
            height: 76,
            color: CupertinoColors.tertiarySystemFill.resolveFrom(context),
            child: f != null && f.existsSync()
                ? Image.file(f, fit: BoxFit.cover, cacheWidth: 200)
                : const Icon(CupertinoIcons.cloud_download, color: CupertinoColors.systemGrey),
          ),
        ),
      ),
    );
  }
}

/// Review a new photo before saving, or view/edit/delete an existing one.
/// Tag a component (optional) and add a caption (typed or dictated).
class PhotoDetailScreen extends ConsumerStatefulWidget {
  const PhotoDetailScreen({super.key, required this.surveyId, required this.room, required this.templateId, required this.items, this.newBytes, this.photo, this.locked = false});
  final String surveyId;
  final Room room;
  final String templateId;
  final List<TemplateItem> items;
  final List<int>? newBytes;
  final Photo? photo;
  final bool locked;
  @override
  ConsumerState<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends ConsumerState<PhotoDetailScreen> {
  late final _caption = TextEditingController(text: widget.photo?.caption ?? '');
  late String? _itemKey = widget.photo?.itemKey;
  File? _file;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final p = widget.photo;
    if (p != null) {
      ref.read(photoRepoProvider).ensureLocal(p, ref.read(syncServiceProvider).backend.downloadPhoto).then(
            (f) => mounted ? setState(() => _file = f) : null,
            onError: (_) => mounted ? setState(() => _error = 'This photo is on the server. Connect to see it.') : null,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.newBytes != null;
    final editable = !widget.locked && ref.read(photoRepoProvider).canTake;
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    final Widget image = isNew
        ? Image.memory(Uint8List.fromList(widget.newBytes!), fit: BoxFit.contain)
        : _file != null
            ? InteractiveViewer(maxScale: 6, child: Image.file(_file!, fit: BoxFit.contain))
            : Center(child: _error == null ? const CupertinoActivityIndicator() : Text(_error!, style: TextStyle(color: secondary)));
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        leading: isNew ? CupertinoButton(padding: EdgeInsets.zero, onPressed: () => Navigator.pop(context), child: const Text('Cancel')) : null,
        middle: Text('${widget.room.number} · ${widget.room.name}', overflow: TextOverflow.ellipsis),
        trailing: editable
            ? CupertinoButton(padding: EdgeInsets.zero, onPressed: _busy ? null : _save, child: Text(isNew ? 'Save' : 'Done', style: const TextStyle(fontWeight: FontWeight.w600)))
            : null,
      ),
      child: SafeArea(
        child: Column(children: [
          Expanded(child: ColoredBox(color: CupertinoColors.black, child: Center(child: image))),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Component (optional)', style: TextStyle(fontSize: 13, color: secondary)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: [
                _chip('Whole room', null, editable),
                for (final it in widget.items) _chip(it.name, it.itemKey, editable),
              ]),
              const SizedBox(height: 10),
              CupertinoTextField(
                controller: _caption,
                onTapOutside: (_) => hideKeyboard(), textInputAction: TextInputAction.done, onSubmitted: (_) => hideKeyboard(), 
                enabled: editable,
                placeholder: 'Caption',
                suffix: editable ? DictationButton(controller: _caption) : null,
              ),
              if (!isNew && editable)
                CupertinoButton(
                  padding: const EdgeInsets.only(top: 8),
                  onPressed: _busy ? null : _delete,
                  child: const Text('Delete photo', style: TextStyle(color: CupertinoColors.systemRed)),
                ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _chip(String label, String? key, bool editable) {
    final on = _itemKey == key;
    return GestureDetector(
      onTap: editable ? () => setState(() => _itemKey = key) : null,
      child: Container(
        constraints: const BoxConstraints(minHeight: 32),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: on ? CupertinoColors.activeBlue : CupertinoColors.tertiarySystemFill.resolveFrom(context),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(label, style: TextStyle(fontSize: 13, color: on ? CupertinoColors.white : null)),
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    final repo = ref.read(photoRepoProvider);
    try {
      if (widget.newBytes != null) {
        await repo.add(surveyId: widget.surveyId, roomId: widget.room.id, bytes: widget.newBytes!, templateId: widget.templateId, itemKey: _itemKey, caption: _caption.text);
      } else {
        await repo.update(widget.photo!.id, caption: _caption.text, itemKey: _itemKey, templateId: widget.templateId, clearItem: _itemKey == null);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) setState(() => _busy = false);
      if (mounted) {
        await showCupertinoDialog(
            context: context,
            builder: (c) => CupertinoAlertDialog(title: Text('$e'.replaceFirst(RegExp(r'^\w+(Error|Exception)[^:]*: '), '')), actions: [
                  CupertinoDialogAction(onPressed: () => Navigator.pop(c), child: const Text('OK')),
                ]));
      }
    }
  }

  Future<void> _delete() async {
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (c) => CupertinoAlertDialog(title: const Text('Delete this photo?'), actions: [
        CupertinoDialogAction(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
        CupertinoDialogAction(isDestructiveAction: true, onPressed: () => Navigator.pop(c, true), child: const Text('Delete')),
      ]),
    );
    if (ok != true) return;
    await ref.read(photoRepoProvider).remove(widget.photo!.id);
    if (mounted) Navigator.pop(context);
  }
}
