# Asset observations (phase 2)

Decided with the product owner on 2026-12-04: the pilot surveys rooms only. Phase 2
adds **asset observations** as a lasting asset register (ISO 55000 style), so each
survey rates the same assets and builds condition history.

## What phase 2 adds

- **Asset templates**: `templates.subject_type = 'asset'`. Each asset template is a
  category (e.g. Fire extinguisher, AHU, Eyewash station) with a pin icon and color,
  its own condition items and weights, and the shared rating scale.
- **Assets table** (new): id, org_id, category template key, room_id (the room it
  sits in), floor_id, plan position (x, y in plan units, fsplan/1), tag, serial,
  manufacturer, model, install year, status, retired. Created in the field by
  dropping a pin, or imported/matched from a CMMS by Excel (COBie-style columns).
- **Observations**: unchanged table. Asset ratings use `location_level = 'asset'`
  and `location_id = asset id`; the unique key (survey, location, template, item)
  already fits.
- **Photos**: `photos.asset_id` (already present, nullable) with `room_id` kept as
  the containing room. Standard name gains the asset tag:
  `Site_Building_Floor_Room_RoomID_AssetTag.NN.jpg`.
- **Plan UI**: a "Rooms / Assets" switch. In Assets mode, tap drops a pin, pins
  are selectable with Tap/Lasso, and bulk update works on pins.
- **Survey projects**: components can be room templates, asset categories, or both.
- **Excel**: Assets sheet in export; asset register import.

## Field workflow (confirmed 2026-12-04)

Assets are found in the field, not pre-loaded:

1. **Place**: the surveyor drops a pin where the asset is seen on the plan and
   picks its category.
2. **Locate automatically**: the pin takes its site, building, floor, unit and
   room from where it lands. The room comes from the room outline under the pin
   (IFC outlines); while only DXF room tags exist, the nearest room tag is
   suggested and the surveyor confirms or changes it. Unit, floor, building and
   site follow the room's existing parent links, so they are never typed.
   Moving a pin re-runs this. A pin outside any room (rare) asks for the room.
3. **Collect data**: category fields (tag, serial, manufacturer, model, size,
   install year...) defined in the asset template, plus photos.
4. **Evaluate**: the category's condition items and weights, same rating scale
   and colors as rooms.

The stored location is the room (plus floor for speed); site, building and unit
are always derived from it, so a Starfish re-import that moves a room to another
unit updates its assets too.

## Ready in the pilot schema (v6)

- `templates.subject_type` (default `'room'`); room surveys only list room templates.
- `photos.asset_id` (nullable).
- `observations.location_level` already generic.

## Open questions

- CMMS in use at YNHH (Maximo, TMS, AiM...) and whether to import its asset list.
- First asset categories.
- Barcode/QR tag scanning.
