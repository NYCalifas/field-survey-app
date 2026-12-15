import 'dart:convert';

import 'package:field_survey/data/import/ifc_plan.dart';
import 'package:flutter_test/flutter_test.dart';

/// A tiny Revit-style IFC: feet, one storey, two rooms (one L-shaped polyline,
/// one rectangle), one wall, an area-plan boundary and an unmatched closet.
String _ifc({bool withSfs = false}) => '''ISO-10303-21;
HEADER;FILE_SCHEMA(('IFC2X3'));ENDSEC;
DATA;
#7=IFCSIUNIT(*,.LENGTHUNIT.,\$,.METRE.);
#9=IFCMEASUREWITHUNIT(IFCLENGTHMEASURE(0.3048),#7);
#10=IFCCONVERSIONBASEDUNIT(#8,.LENGTHUNIT.,'FOOT',#9);
#1=IFCCARTESIANPOINT((0.,0.,0.));
#2=IFCDIRECTION((0.,0.,1.));
#3=IFCDIRECTION((1.,0.,0.));
#4=IFCAXIS2PLACEMENT3D(#1,#2,#3);
#5=IFCLOCALPLACEMENT(\$,#4);
#30=IFCBUILDINGSTOREY('s1',#6,'01',\$,\$,#5,\$,'01',.ELEMENT.,0.);
#31=IFCBUILDINGSTOREY('s2',#6,'02',\$,\$,#5,\$,'02',.ELEMENT.,12.);
#40=IFCCARTESIANPOINT((100.,50.,0.));
#41=IFCAXIS2PLACEMENT3D(#40,#2,#3);
#42=IFCLOCALPLACEMENT(#5,#41);
#50=IFCCARTESIANPOINT((0.,0.));
#51=IFCCARTESIANPOINT((20.,0.));
#52=IFCCARTESIANPOINT((20.,10.));
#53=IFCCARTESIANPOINT((10.,10.));
#54=IFCCARTESIANPOINT((10.,20.));
#55=IFCCARTESIANPOINT((0.,20.));
#56=IFCPOLYLINE((#50,#51,#52,#53,#54,#55,#50));
#57=IFCARBITRARYCLOSEDPROFILEDEF(.AREA.,\$,#56);
#58=IFCEXTRUDEDAREASOLID(#57,#4,#2,8.);
#59=IFCSHAPEREPRESENTATION(#24,'Body','SweptSolid',(#58));
#60=IFCPRODUCTDEFINITIONSHAPE(\$,\$,(#59));
#61=IFCSPACE('r1',#6,'NP-1-101',\$,\$,#42,#60,'OFFICE',.ELEMENT.,.INTERNAL.,\$);
#70=IFCCARTESIANPOINT((30.,5.));
#71=IFCDIRECTION((1.,0.));
#72=IFCAXIS2PLACEMENT2D(#70,#71);
#73=IFCRECTANGLEPROFILEDEF(.AREA.,\$,#72,10.,10.);
#74=IFCEXTRUDEDAREASOLID(#73,#4,#2,8.);
#75=IFCSHAPEREPRESENTATION(#24,'Body','SweptSolid',(#74));
#76=IFCPRODUCTDEFINITIONSHAPE(\$,\$,(#75));
#77=IFCSPACE('r2',#6,'Room 102',\$,\$,#42,#76,'STORAGE',.ELEMENT.,.INTERNAL.,\$);
#78=IFCSPACE('r3',#6,'NP-1-103',\$,\$,#42,#76,'CLOSET',.ELEMENT.,.INTERNAL.,\$);
#88=IFCSPACE('r4',#6,'NP-1-104',\$,\$,#42,#76,'CLEAN UTIL',.ELEMENT.,.INTERNAL.,\$);
#89=IFCSPACE('r5',#6,'NP-1-999',\$,\$,#42,#76,'CLOSET',.ELEMENT.,.INTERNAL.,\$);
#98=IFCSPACE('a2',#6,'Area:3162247',\$,\$,#42,#76,'Building Gross - First Floor',.ELEMENT.,.INTERNAL.,\$);
#79=IFCSPACE('a1',#6,'1',\$,\$,#42,#76,'Area',.ELEMENT.,.INTERNAL.,\$);
#80=IFCCARTESIANPOINT((0.,-1.));
#81=IFCAXIS2PLACEMENT2D(#80,#71);
#82=IFCRECTANGLEPROFILEDEF(.AREA.,\$,#81,40.,0.5);
#83=IFCEXTRUDEDAREASOLID(#82,#4,#2,10.);
#84=IFCBOOLEANCLIPPINGRESULT(.DIFFERENCE.,#83,#99);
#85=IFCSHAPEREPRESENTATION(#24,'Body','Clipping',(#84));
#86=IFCPRODUCTDEFINITIONSHAPE(\$,\$,(#85));
#87=IFCWALLSTANDARDCASE('w1',#6,'Wall',\$,\$,#42,#86,'x');
#90=IFCRELAGGREGATES('g1',#6,\$,\$,#30,(#61,#77,#78,#79,#88,#89,#98));
#91=IFCRELCONTAINEDINSPATIALSTRUCTURE('g2',#6,\$,\$,(#87),#30);
${withSfs ? "#95=IFCPROPERTYSINGLEVALUE('sfs_room_id',\$,IFCTEXT('7'),\$);\n#96=IFCPROPERTYSET('p1',#6,'Other',\$,(#95));\n#97=IFCRELDEFINESBYPROPERTIES('d1',#6,\$,\$,(#77),#96);" : ''}
ENDSEC;
END-ISO-10303-21;
''';

void main() {
  final rooms = [
    (sourceRoomId: 1, number: 'NP-1-101', name: 'Office', floorId: 'np01'),
    (sourceRoomId: 7, number: 'NP-1-102', name: 'Storage', floorId: 'np01'),
    (sourceRoomId: 9, number: 'NP-1-103', name: 'Lounge', floorId: 'np01'),
    (sourceRoomId: 10, number: 'NP-1-104', name: 'Clean utility', floorId: 'np01'),
    (sourceRoomId: 20, number: 'NP-2-201', name: 'Office', floorId: 'np02'),
  ];

  test('IfcSpace footprints become room outlines in inches, y down', () {
    final res = convertIfcToPlans(_ifc(), rooms);
    expect(res.spacesFound, 5, reason: "area-plan boundaries ('Area') are not rooms");
    expect(res.byId, isFalse);
    final plan = res.plans.single;
    expect(plan.storey, '01');
    expect(plan.floorIds, ['np01']);
    expect(plan.placed, 3);
    expect([for (final r in plan.unplaced) r.number], ['NP-1-102']);
    final j = jsonDecode(plan.json) as Map<String, dynamic>;
    expect(j['source'], 'ifc');
    final room = (j['rooms'] as List).firstWhere((r) => r['sourceRoomId'] == 1) as Map<String, dynamic>;
        final o = [for (final p in room['outline'] as List) [(p[0] as num).toDouble(), (p[1] as num).toDouble()]];
    expect(o.length, 7);
    // 20 ft wide = 240 in; y is flipped so the room's top edge (y=20 ft) is above its bottom.
    final xs = o.map((p) => p[0]), ys = o.map((p) => p[1]);
    expect(xs.reduce((a, b) => a > b ? a : b) - xs.reduce((a, b) => a < b ? a : b), closeTo(240, 0.2));
    expect(ys.reduce((a, b) => a > b ? a : b) - ys.reduce((a, b) => a < b ? a : b), closeTo(240, 0.2));
    // L-shaped room: the marker sits inside the L, not in its empty corner.
    final a = room['anchor'] as List;
    final ax = (a[0] as num).toDouble() - xs.reduce((p, q) => p < q ? p : q), ay = ys.reduce((p, q) => p > q ? p : q) - (a[1] as num).toDouble();
    expect(ax < 120 || ay < 120, isTrue);
    expect((j['layers'] as Map)['wall'], isNotEmpty, reason: 'clipped wall keeps its footprint');
    expect((j['layers'] as Map)['detl'], isNotEmpty, reason: 'unmatched rooms stay as linework');
  });

  test('sfs_room_id links a room even when its number differs', () {
    final res = convertIfcToPlans(_ifc(withSfs: true), rooms);
    expect(res.byId, isTrue);
    final ids = [for (final r in (jsonDecode(res.plans.single.json)['rooms'] as List)) r['sourceRoomId']];
    expect(ids, containsAll([1, 7]));
  });

  test('a model with no matching rooms gives no plans', () {
    final res = convertIfcToPlans(_ifc(), [(sourceRoomId: 5, number: 'XX-1', name: 'x', floorId: 'f')]);
    expect(res.plans, isEmpty);
    expect(res.spacesFound, 5);
  });
}
