// Room photos: taken for one room at a time, stored on the device first,
// uploaded in the background, and named to the YNHH standard on export.
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:image/image.dart' as img;
import 'package:uuid/uuid.dart';

import '../domain/session.dart';
import 'db.dart';
import 'repository.dart' show IsoSerializer;

/// Folder for photo files on this device (app documents/photos). Set at
/// start-up. Rows store only the file name: iOS moves the app folder on updates.
Directory photoDirectory = Directory('${Directory.systemTemp.path}/field_survey_photos');

/// The device file for a photo, or null when this device only has the server copy.
File? photoFile(Photo p) => p.localPath.isEmpty ? null : File('${photoDirectory.path}/${p.localPath}');

/// Longest side after resizing; keeps photos around 300-500 KB.
const photoMaxSide = 1600;

/// Location parts used in the standard photo name.
class PhotoNameParts {
  const PhotoNameParts({required this.siteCode, required this.buildingCode, required this.floorCode, required this.roomNumber, required this.roomId});
  final String siteCode, buildingCode, floorCode, roomNumber;
  final int roomId; // Starfish Room ID (sfs_room_id)
}

/// Standard name: SiteCode_BuildingCode_Floor_Room_RoomID.NN.jpg
/// e.g. YSC_SP_01_SP-1-352A_48213.01.jpg. Characters that are unsafe in file
/// names become "-". [seq] starts at 1.
String standardPhotoName(PhotoNameParts p, int seq) {
  String clean(String s) => s.trim().replaceAll(RegExp(r'[^A-Za-z0-9.-]+'), '-').replaceAll(RegExp(r'-+'), '-').replaceAll(RegExp(r'^-|-$'), '');
  return '${clean(p.siteCode)}_${clean(p.buildingCode)}_${clean(p.floorCode)}_${clean(p.roomNumber)}_${p.roomId}.${seq.toString().padLeft(2, '0')}.jpg';
}

/// Resizes to [photoMaxSide] and re-encodes as JPEG. Re-encoding drops all
/// metadata (EXIF, including GPS location) for privacy.
(List<int>, int, int) preparePhoto(List<int> original) {
  final decoded = img.decodeImage(Uint8List.fromList(original));
  if (decoded == null) throw ArgumentError('That file is not a photo the app can read');
  var im = img.bakeOrientation(decoded);
  if (im.width > photoMaxSide || im.height > photoMaxSide) {
    im = im.width >= im.height ? img.copyResize(im, width: photoMaxSide) : img.copyResize(im, height: photoMaxSide);
  }
  im.exif = img.ExifData();
  return (img.encodeJpg(im, quality: 82), im.width, im.height);
}

class PhotoRepo {
  PhotoRepo(this.db, this.session);
  final AppDatabase db;
  final AppSession session;
  static const _uuid = Uuid();

  bool get canTake => Permissions.can(session.role, 'photo.take');

  Stream<List<Photo>> watchRoom(String surveyId, String roomId) => (db.select(db.photos)
        ..where((p) => p.surveyId.equals(surveyId) & p.roomId.equals(roomId) & p.retired.equals(false))
        ..orderBy([(p) => OrderingTerm(expression: p.takenAt)]))
      .watch();

  /// Saves a photo for one room. [itemKey] optionally tags a component.
  Future<Photo> add({required String surveyId, required String roomId, required List<int> bytes, String? templateId, String? itemKey, String? caption}) async {
    if (!canTake) throw StateError('Your role cannot take photos');
    final (jpeg, w, h) = preparePhoto(bytes);
    final id = _uuid.v4();
    await photoDirectory.create(recursive: true);
    final file = File('${photoDirectory.path}/$id.jpg');
    await file.writeAsBytes(jpeg, flush: true);
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await db.into(db.photos).insert(PhotosCompanion.insert(
            id: id, orgId: session.orgId, surveyId: surveyId, roomId: roomId, templateId: Value(itemKey == null ? null : templateId), itemKey: Value(itemKey),
            caption: Value(caption?.trim().isEmpty ?? true ? null : caption!.trim()), takenBy: session.userId, takenAt: now,
            localPath: Value('$id.jpg'), remotePath: '${session.orgId}/$surveyId/$id.jpg', width: Value(w), height: Value(h),
            deviceId: Value(session.deviceId), dirty: const Value(true), updatedAt: Value(now)));
      await _queue(id);
      await _audit(id, 'photo-add');
    });
    return (db.select(db.photos)..where((p) => p.id.equals(id))).getSingle();
  }

  Future<void> update(String id, {String? caption, String? itemKey, String? templateId, bool clearItem = false}) async {
    await db.transaction(() async {
      await (db.update(db.photos)..where((p) => p.id.equals(id))).write(PhotosCompanion(
            caption: caption == null ? const Value.absent() : Value(caption.trim().isEmpty ? null : caption.trim()),
            itemKey: clearItem ? const Value(null) : (itemKey == null ? const Value.absent() : Value(itemKey)),
            templateId: clearItem ? const Value(null) : (templateId == null ? const Value.absent() : Value(templateId)),
            updatedAt: Value(DateTime.now().toUtc()), dirty: const Value(true)));
      await _queue(id);
      await _audit(id, 'photo-edit');
    });
  }

  /// Soft delete: hidden everywhere, kept in the history.
  Future<void> remove(String id) async {
    await db.transaction(() async {
      await (db.update(db.photos)..where((p) => p.id.equals(id)))
          .write(PhotosCompanion(retired: const Value(true), updatedAt: Value(DateTime.now().toUtc()), dirty: const Value(true)));
      await _queue(id);
      await _audit(id, 'photo-delete');
    });
  }

  /// Standard names for every photo of a survey, numbered per room by time taken.
  Future<Map<String, String>> standardNames(String surveyId) => photoStandardNames(db, surveyIds: [surveyId]);

  /// Fetches the server copy into this device's photo folder (on demand, when online).
  Future<File?> ensureLocal(Photo p, Future<List<int>> Function(String remotePath) download) async {
    final f = photoFile(p);
    if (f != null && await f.exists()) return f;
    if (!p.uploaded) return null;
    final bytes = await download(p.remotePath);
    await photoDirectory.create(recursive: true);
    final out = File('${photoDirectory.path}/${p.id}.jpg');
    await out.writeAsBytes(bytes, flush: true);
    // Device-only column: not queued for sync.
    await (db.update(db.photos)..where((x) => x.id.equals(p.id))).write(PhotosCompanion(localPath: Value('${p.id}.jpg')));
    return out;
  }

  Future<void> _queue(String id) async {
    final row = await (db.select(db.photos)..where((p) => p.id.equals(id))).getSingle();
    await db.into(db.outbox).insert(OutboxCompanion.insert(entity: 'photos', entityId: id, op: 'upsert', payloadJson: jsonEncode(row.toJson(serializer: const IsoSerializer()))));
  }

  Future<void> _audit(String id, String action) => db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
      id: _uuid.v4(), orgId: session.orgId, userId: session.userId, deviceId: session.deviceId, entity: 'photos', entityId: id, action: action, at: DateTime.now().toUtc()));
}

/// Standard names (photo id -> name) for the photos of [surveyIds] (null = all),
/// numbered .01, .02 ... per survey and room by time taken. Numbers are given
/// at export time, so devices working offline can never clash.
Future<Map<String, String>> photoStandardNames(AppDatabase db, {List<String>? surveyIds}) async {
  final q = db.select(db.photos)
    ..where((p) => p.retired.equals(false))
    ..orderBy([(p) => OrderingTerm(expression: p.takenAt), (p) => OrderingTerm(expression: p.id)]);
  if (surveyIds != null) q.where((p) => p.surveyId.isIn(surveyIds));
  final parts = <String, PhotoNameParts>{};
  final seq = <String, int>{};
  final out = <String, String>{};
  for (final p in await q.get()) {
    final np = parts[p.roomId] ??= await photoNameParts(db, p.roomId);
    final key = '${p.surveyId}|${p.roomId}';
    final n = seq[key] = (seq[key] ?? 0) + 1;
    out[p.id] = standardPhotoName(np, n);
  }
  return out;
}

Future<PhotoNameParts> photoNameParts(AppDatabase db, String roomId) async {
  final r = await (db.select(db.rooms)..where((x) => x.id.equals(roomId))).getSingle();
  final f = await (db.select(db.floors)..where((x) => x.id.equals(r.floorId))).getSingle();
  final b = await (db.select(db.buildings)..where((x) => x.id.equals(f.buildingId))).getSingle();
  final s = await (db.select(db.sites)..where((x) => x.id.equals(b.siteId))).getSingle();
  return PhotoNameParts(siteCode: s.code, buildingCode: b.code, floorCode: f.code, roomNumber: r.number, roomId: r.sourceRoomId);
}
