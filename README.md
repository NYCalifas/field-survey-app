# Field Survey

Offline-first app for walking YNHH spaces and rating room conditions, one
codebase for iPad, iPhone (iOS/iPadOS 26+) and Windows 11, with an Apple
(Cupertino) look on every platform.

Pilot scope (phase 0/MVP). Spec: the "Field Survey Evaluation App: Development Plan" doc.

## What's here

| Area | Where | Status |
|---|---|---|
| Local database (SQLite via Drift), org ID + UUID + audit on every record | `lib/data/db.dart` | done |
| Starfish Space Excel import: preview, confirm, re-import by Room ID, retire missing | `lib/data/import/` | done |
| Starter templates (Architectural, MEP, FF&E) with UNIFORMAT II codes, shared 5-point scale | `lib/domain/` | done |
| Template assignment per level with inheritance | `Repository.templateKeysForRoom` | done (admin UI later) |
| Bulk update, only touched fields, undo, locked surveys reject changes | `lib/data/repository.dart` | done |
| Floor plan: tap, lasso, select by type or unit, bulk panel, legend | `lib/features/floor_plan/`, `lib/features/survey/` | done (DXF tags) |
| Room checklist, "rate unrated Good", required note for Poor/Critical, report wrong data | `lib/features/survey/room_screen.dart` | done |
| Excel export, one row per observation with the full location chain | `lib/data/export/` | done |
| Offline badge, pending count, background sync with backoff | `lib/features/sync/` | done, needs a backend to test |
| Supabase schema with row-level security and role switches | `supabase/migrations/0001_init.sql` | written, not yet applied |
| Email + password sign-in, self-service reset | `lib/features/auth/` | done, needs a backend |
| Photos, results import, reports dashboards, template builder | | next |
| IFC room outlines | `tools/` + `plan_model.dart` | waiting for the IFC export |

## Floor plans

Plans use one format, `fsplan/1` ([docs/floor-plan-format.md](docs/floor-plan-format.md)).
Today `tools/dxf_to_plan.py` builds it from the Revit sheet DXF: rooms are placed at
their room tags. When the IFC export arrives, an IFC converter writes the same format
with real outlines keyed on `sfs_room_id`; the app already hit-tests and shades outlines.

```
pip install ezdxf openpyxl
python3 tools/dxf_to_plan.py BP_01.dxf starfish.xlsx YSC-01.fsplan.json
```
Then in the app: Admin and data > Import floor plan.

## Run

```
flutter pub get
dart run build_runner build -d   # after changing lib/data/db.dart
flutter test
flutter run -d macos             # or windows / an iPad
```

Without backend settings the app runs local-only. To sync:

```
flutter run --dart-define=SUPABASE_URL=https://xxxx.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=...
```

Never commit keys. Sample YNHH data files are git-ignored.
