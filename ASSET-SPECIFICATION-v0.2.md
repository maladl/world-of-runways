# Shared asset specification | v0.2 | Draft for the comparison
27 December 2026 | Applies to [the experiment PRD](ASSET-EXPERIMENTS-v0.1.md)

**[Likely] Goal.** Keep one editable source per asset and reproduce the same visual input in Godot and Unreal. A second tool should earn its place by fixing a specific problem.

| Stage | Responsibility | Evidence to retain |
| --- | --- | --- |
| Source | Existing Cairo 05 first. Optional Meshy geometry or initial textures. | Preserve originals, prompt, model version, task ID, cost and rights status. |
| Blender | Working master for proportions, component separation, origins, UVs and final export. | Save a new .blend and a GLB. Reimport the GLB, measure, and record axis conversion. |
| MaterialCraft | Reusable tileable asphalt, sand and concrete if existing maps are insufficient. | Editable graphs and portable maps. No directional lighting baked into base color. |
| TextureCraft | Only where paint, weathering or livery masks require editing. | Preserve layers. Reuse acceptable Meshy textures. |
| VectorCraft | Precise markings, pitch geometry and logos. | Keep vector sources and export masks as needed. |
| Engines | Camera, interaction, lighting, wetness, shader logic and UI. | Record per-engine import overrides. Keep shared exports immutable. |

[Certain] Existing asphalt and sand files are color maps. No matching surface map set or interchange parity has been established. [Original inventory](Art/Inventory.csv).

## Proposed acceptance checks
- [Likely] Keep raw sources untouched. Use a new versioned subfolder inside this design folder for working copies, exports, renders and measurements. Retain rejected generations.
- [Likely] In export copies, use meters and a one-meter reference. Record model length, width, height, forward direction, up axis, pivot and wheel contact height. Preserve aircraft scale in the frame. The compressed runway is unsuitable as a ruler.
- [Likely] Record the selected aircraft reference length. For a 38 m aircraft shown at 120 px, a 4.5 m car occupies 14.2 px and an 11 m truck 34.7 px. At 2× double those sizes. These figures are examples. Check against the chosen real dimensions with one pixel rounding tolerance.
- [Likely] Use GLB for first interchange, retain independent texture sources and record color spaces, channel packing, normals and UV seams. Validate glTF imports in both editors before promising portability. Use separate livery masks and shared geometry. Check a second colorway without regeneration.
- [Likely] Freeze one version of the shared kit with file hashes and a camera reference before either scored engine pass. The editable source stays outside engine import folders. Keep a change log and require the same revision on both sides.
## Aircraft materials | Revision 0.2, 27 December 2026

[Certain] NerdyTazz approved naming materials by purpose and avoiding fixed surface indices. This updates the pipeline notes for future exports. Keep the frozen comparison kit, originals and successful variants unchanged.

| Stable name | Purpose |
| --- | --- |
| Livery_Primary | Main airline color |
| Livery_Secondary | Optional accent |
| Livery_Logo | Optional airline mark |
| Fuselage | Base body finish |
| Cockpit_Glass | Flight deck windows |
| Engine_Metal | Engine hardware |
| Wing_Surface | Unpainted wing surfaces |
| Landing_Gear | Gear and wheels |

- In Blender, keep the same semantic material names across aircraft and liveries. Store colors and texture paths separately. Do not encode the paint color, airline or slot number into the role. Share geometry. Where one mask controls multiple roles, map the roles to its channels in the manifest.
- Record the exported material name, mesh, intended painted parts, UV set, masks and any engine-specific alias. Check what each importer actually exposes. Resolve the role to its current surface or material slot at import or load time. Cache that mapping only until the next reimport.
- For Godot, inspect ArrayMesh surface names and apply a per-instance surface material override. For Unreal, inspect the imported material slot names and use the verified name mapping. An imported material name and a mesh surface name can differ. Explicitly list every intended target when one role spans multiple meshes.
- If a required role is missing or ambiguous, keep the source appearance and report the asset and role. Never silently guess an index. Avoid duplicating geometry just to recolor it.
- Acceptance test: change the primary livery on one instance, leave a second unchanged, and verify glass, markings, lighting, transform and dimensions. Reorder slots in a working copy, reimport, and repeat. Record hands-on time, import time and broken references separately.

[Certain] Legacy exception for Cairo-01: the teal NL204 surface called 008d91 and the red Alternate_red correspond to Livery_Primary on this model only. Godot exposed index 2 in this revision. The separate test preserved vertex positions and the resource ID. A future reordering test is still pending.
