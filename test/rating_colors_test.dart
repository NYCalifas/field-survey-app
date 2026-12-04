import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/repository.dart';
import 'package:field_survey/domain/rating_scale.dart';
import 'package:field_survey/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('contrast ratio follows WCAG', () {
    expect(contrastRatio(0xFF000000, 0xFFFFFFFF), closeTo(21, 0.01));
    expect(contrastRatio(0xFFFFCC00, 0xFFFFFFFF), lessThan(3)); // default yellow is flagged on white
    expect(textColorOn(0xFFFFCC00), 0xFF000000);
    expect(textColorOn(0xFF1D1D1F), 0xFFFFFFFF);
  });

  test('admin colour change is stored, synced, audited and survives bad data', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final repo = Repository(db, const AppSession(orgId: ynhhOrgId, userId: 'admin', deviceId: 'd', role: Role.admin));
    await repo.seedStarterTemplatesIfEmpty();
    final before = await db.outbox.count().getSingle();

    await repo.updateScaleColors({1: 0xFF5856D6});
    final scale = await repo.watchScale().first;
    expect(scale.byValue(1)!.colorHex, 0xFF5856D6);
    expect(scale.byValue(5)!.colorHex, ConditionScale.standard.byValue(5)!.colorHex, reason: 'other ratings unchanged');
    expect(await db.outbox.count().getSingle(), before + 2, reason: "the scale row and its audit event");
    expect((await db.select(db.auditEvents).get()).where((a) => a.entity == 'rating_scales'), hasLength(1));

    expect(ConditionScale.fromStored('x', 'x', 'not json').values, ConditionScale.standard.values);
    await db.close();
  });
}
