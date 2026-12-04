/// Starter templates shipped with the app (editable by admins).
/// Items carry UNIFORMAT II (ASTM E1557) element codes so results roll up.
class StarterItem {
  const StarterItem(this.key, this.name, this.uniformat, [this.help]);
  final String key;
  final String name;
  final String uniformat;
  final String? help;
}

class StarterCategory {
  const StarterCategory(this.name, this.items);
  final String name;
  final List<StarterItem> items;
}

class StarterTemplate {
  const StarterTemplate(this.key, this.name, this.discipline, this.categories, {this.optionalPack = false});
  final String key;
  final String name;
  final String discipline;
  final List<StarterCategory> categories;
  final bool optionalPack;
}

const starterTemplates = <StarterTemplate>[
  StarterTemplate('arch', 'Architectural', 'Architectural', [
    StarterCategory('Interior finishes', [
      StarterItem('arch.walls', 'Walls', 'C3010'),
      StarterItem('arch.floors', 'Floor finish', 'C3020'),
      StarterItem('arch.ceiling', 'Ceiling', 'C3030'),
    ]),
    StarterCategory('Interior construction', [
      StarterItem('arch.doors', 'Doors and frames', 'C1020'),
      StarterItem('arch.hardware', 'Door hardware', 'C1020'),
      StarterItem('arch.millwork', 'Millwork and casework', 'C1030'),
      StarterItem('arch.windows', 'Windows and glazing', 'B2020'),
    ]),
  ]),
  StarterTemplate('mep', 'Mechanical, electrical, plumbing', 'MEP', [
    StarterCategory('HVAC', [
      StarterItem('mep.diffusers', 'Supply and return diffusers', 'D3040'),
      StarterItem('mep.thermostat', 'Thermostat / controls', 'D3060'),
    ]),
    StarterCategory('Electrical', [
      StarterItem('mep.lighting', 'Lighting', 'D5020'),
      StarterItem('mep.outlets', 'Outlets and switches', 'D5010'),
      StarterItem('mep.detectors', 'Smoke / CO detectors', 'D5030'),
    ]),
    StarterCategory('Plumbing', [
      StarterItem('mep.fixtures', 'Plumbing fixtures', 'D2010'),
    ]),
  ]),
  StarterTemplate('ffe', 'Furniture (FF&E)', 'Furniture', [
    StarterCategory('Furniture', [
      StarterItem('ffe.seating', 'Seating', 'E2020'),
      StarterItem('ffe.worksurfaces', 'Work surfaces', 'E2020'),
      StarterItem('ffe.storage', 'Storage', 'E2010'),
      StarterItem('ffe.patient', 'Patient furniture', 'E2020'),
    ]),
  ]),
];
