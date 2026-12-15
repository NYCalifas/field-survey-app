# Floor plan format `fsplan/1`

One JSON file per Revit sheet. A sheet can cover the same level of several
buildings (the YSC first floor covers four pavilions), so a plan is linked to
every floor that has a room on it.

```json
{
  "format": "fsplan/1",
  "source": "dxf-tags | ifc | dwg-polylines",
  "units": "drawing",
  "width": 6905, "height": 5661,
  "layers": { "wall": "M0 0L10 0 10 10M...", "door": "...", "glaz": "...", "stair": "...", "fixt": "...", "detl": "..." },
  "rooms": [
    { "sourceRoomId": 111522, "number": "5418", "anchor": [1234, 567], "outline": null }
  ],
  "unplaced": [ { "sourceRoomId": 262731, "number": "NP-1-3009B", "name": "PAT. ROOM" } ]
}
```

* Coordinates: origin top-left, y down, drawing units.
* `layers`: background linework as polylines (`M x y` starts, `L x y x y ...` continues).
* `rooms[].sourceRoomId`: the Starfish Room ID. This is the only link to the room record.
* `rooms[].anchor`: where the marker sits (the room tag today).
* `rooms[].outline`: polygon from IFC (`IfcSpace` footprint), or `null`.
* `unplaced`: Starfish rooms not found on the sheet, listed for the admin to fix.

## Sources

| Source | Room link | Outline | Tool |
|---|---|---|---|
| `dxf-tags` | Room tag text = Starfish Room Number (99.6% on YSC 1st floor) | none | `tools/dxf_to_plan.py` |
| `ifc` | Revit parameter `sfs_room_id` = Starfish Room ID when exported (Revit property sets on), else IfcSpace.Name = Starfish Room Number | IfcSpace footprint (extrusion profile or bottom face of a brep); walls/columns as background; one plan per storey, units inches | `lib/data/import/ifc_plan.dart` (on device, Admin › Import floor plan) |
| `dwg-polylines` (fallback) | Room number text inside each polyline | polyline | not built |

The app treats all three the same: it shades and hit-tests outlines when present
and falls back to a marker at the anchor.
