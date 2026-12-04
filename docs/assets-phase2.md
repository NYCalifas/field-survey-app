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

## Ready in the pilot schema (v6)

- `templates.subject_type` (default `'room'`); room surveys only list room templates.
- `photos.asset_id` (nullable).
- `observations.location_level` already generic.

## Open questions

- CMMS in use at YNHH (Maximo, TMS, AiM...) and whether to import its asset list.
- First asset categories.
- Barcode/QR tag scanning.
