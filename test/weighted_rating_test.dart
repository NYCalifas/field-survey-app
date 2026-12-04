import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/template_repo.dart';
import 'package:field_survey/domain/rating_scale.dart';
import 'package:field_survey/domain/session.dart';
import 'package:field_survey/features/survey/floor_data.dart';
import 'package:flutter_test/flutter_test.dart';

Observation _obs(String room, String item, int? rating) => Observation(
    id: '$room/$item', orgId: ynhhOrgId, updatedAt: DateTime(2026), dirty: false, retired: false, surveyId: 's',
    locationLevel: 'room', locationId: room, templateId: 'arch@1', itemKey: item, rating: rating);

void main() {
  test('weighted average leaves out N/A and re-balances', () {
    expect(weightedAverage([(4, 1), (4, 1), (1, 1), (1, 1)]), 2.5);
    expect(roundRating(2.5), 3, reason: 'half rounds up');
    expect(weightedAverage([(4, 3), (1, 1)]), closeTo(3.25, 1e-9));
    expect(weightedAverage([(4, 1), (0, 5)]), 4, reason: 'N/A item ignored');
    expect(weightedAverage([(0, 1)]), 0);
    expect(weightedAverage([(null, 1)]), isNull);
    expect(weightedAverage([(4, 0), (2, 0)]), 2, reason: 'all-zero weights fall back to worst');
  });

  test('room status: weighted overall, single item, critical flag', () {
    const keys = ['walls', 'floors', 'ceil', 'doors'];
    final idx = ObservationIndex([
      _obs('r1', 'walls', 4), _obs('r1', 'floors', 4), _obs('r1', 'ceil', 1), _obs('r1', 'doors', 3),
      _obs('r2', 'walls', 4),
    ], 'arch@1');
    expect(idx.status('r1', keys), 3, reason: '(4+4+1+3)/4 = 3.0');
    expect(idx.status('r1', keys, weights: {'walls': 3, 'floors': 1, 'ceil': 1, 'doors': 1}), 3, reason: '20/6 = 3.33');
    expect(idx.status('r1', keys, weights: {'walls': 0, 'floors': 0, 'ceil': 1, 'doors': 0}), 1);
    expect(idx.status('r1', keys, onlyItem: 'walls'), 4);
    expect(idx.hasCritical('r1', keys), isTrue);
    expect(idx.status('r2', keys), -1, reason: 'in progress');
    expect(idx.status('r2', keys, onlyItem: 'walls'), 4);
    expect(idx.status('r3', keys), isNull);
  });

  test('item weights are saved with the template', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = TemplateRepo(db, const AppSession(orgId: ynhhOrgId, userId: 'a', deviceId: 'd', role: Role.admin));
    final id = await repo.saveDraft(TemplateDraft(name: 'Arch', discipline: 'Architectural', categories: [
      CategoryDraft(name: 'Interiors', items: [ItemDraft(name: 'Walls', weight: 3), ItemDraft(name: 'Doors')]),
    ]));
    final items = (await repo.load(id)).categories.single.items;
    expect(items.map((i) => i.weight), [3, 1]);
  });
}
