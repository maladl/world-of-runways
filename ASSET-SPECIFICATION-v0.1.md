# Shared asset specification | Draft for the comparison
26 December 2026 · Applies to [the experiment PRD](ASSET-EXPERIMENTS-v0.1.md)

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