import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:excel/excel.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/export/excel_export.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/data/photos.dart';
import 'package:field_survey/data/repository.dart';
import 'package:field_survey/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import 'starfish_import_test.dart' show header, row;

void main() {
  test('standard name: Site_Building_Floor_Room_RoomID.NN.jpg', () {
    const p = PhotoNameParts(siteCode: 'YSC', buildingCode: 'SP', floorCode: '01', roomNumber: 'SP-1-352A', roomId: 48213);
    expect(standardPhotoName(p, 1), 'YSC_SP_01_SP-1-352A_48213.01.jpg');
    expect(standardPhotoName(p, 12), 'YSC_SP_01_SP-1-352A_48213.12.jpg');
    const odd = PhotoNameParts(siteCode: 'Y SC', buildingCode: 'S/P', floorCode: '1st', roomNumber: ' 352 A ', roomId: 7);
    expect(standardPhotoName(odd, 3), 'Y-SC_S-P_1st_352-A_7.03.jpg');
  });

  test('photos are resized and re-encoded without metadata', () {
    final big = img.Image(width: 4000, height: 3000);
    big.exif.imageIfd['Make'] = 'TestCam';
    final (jpeg, w, h) = preparePhoto(img.encodeJpg(big));
    expect((w, h), (photoMaxSide, 1200));
    final back = img.decodeJpg(Uint8List.fromList(jpeg))!;
    expect(back.exif.imageIfd.isEmpty, isTrue);
  });

  test('photos are numbered per room by time taken and listed in the export', () async {
    photoDirectory = await Directory.systemTemp.createTemp('photos_test');
    addTearDown(() => photoDirectory.delete(recursive: true));
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final s = AppSession(orgId: ynhhOrgId, userId: 'u1', deviceId: 'd1', role: Role.facilitiesManager);
    final imp = StarfishImporter(db, s);
    await imp.commit(await imp.preview([header, row(1, '101'), row(2, '102')]), fileName: 't.xlsx');
    final repo = Repository(db, s);
    await repo.seedStarterTemplatesIfEmpty();
    final rooms = await db.select(db.rooms).get();
    final survey = await repo.openOrCreateSurvey(scopeLevel: 'floor', scopeId: rooms.first.floorId, name: 'F1');
    final photos = PhotoRepo(db, s);
    final jpg = img.encodeJpg(img.Image(width: 20, height: 10));
    final a1 = await photos.add(surveyId: survey.id, roomId: rooms[0].id, bytes: jpg);
    final b1 = await photos.add(surveyId: survey.id, roomId: rooms[1].id, bytes: jpg, templateId: 'arch@1', itemKey: 'arch.walls', caption: 'Crack');
    final a2 = await photos.add(surveyId: survey.id, roomId: rooms[0].id, bytes: jpg);
    final gone = await photos.add(surveyId: survey.id, roomId: rooms[0].id, bytes: jpg);
    await photos.remove(gone.id);
    // The database keeps whole seconds; space the photos out so the order is known.
    final t0 = DateTime.utc(2026, 12, 4, 9);
    for (final (i, p) in [a1, b1, a2, gone].indexed) {
      await (db.update(db.photos)..where((x) => x.id.equals(p.id))).write(PhotosCompanion(takenAt: Value(t0.add(Duration(minutes: i)))));
    }

    final names = await photos.standardNames(survey.id);
    expect(names.length, 3, reason: 'deleted photos are left out');
    expect(names[a1.id], endsWith('_${rooms[0].sourceRoomId}.01.jpg'));
    expect(names[a2.id], endsWith('_${rooms[0].sourceRoomId}.02.jpg'));
    expect(names[b1.id], endsWith('_${rooms[1].sourceRoomId}.01.jpg'));
    expect(File('${photoDirectory.path}/${a1.localPath}').existsSync(), isTrue);

    final book = Excel.decodeBytes(await ExcelExporter(db).exportObservations());
    final sheet = book['Photos'];
    expect(sheet.maxRows, 4);
    final cells = [for (final r in sheet.rows.skip(1)) r[0]!.value.toString()];
    expect(cells, containsAll(names.values));
    final walls = sheet.rows.skip(1).firstWhere((r) => r[0]!.value.toString() == names[b1.id]);
    expect(walls[7]!.value.toString(), 'Walls');
    expect(walls[8]!.value.toString(), 'Crack');
  });
}
