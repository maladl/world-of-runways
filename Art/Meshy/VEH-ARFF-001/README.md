# VEH-ARFF-001 | Cairo airport fire engine trial

26 December 2026 | Meshy 3D to Blender | Concept candidate

[Certain] Meshy balance 3,100 to 3,055. Three geometry previews cost 35 credits. One T3 PBR texture pass cost 10. Total 45 of 60. No separate remesh or resize. See [manifest](manifest.json) for prompts, model settings and task IDs.

[Certain] [Blender comparison](Review.png) shows overhead and side views, nose left. Rows follow the table. Each original GLB is untouched. The inspection scene normalizes overall length to 11 m for comparison only. Width includes protrusions. Imported triangles are measured from GLB, which does not establish editable source quad quality.

| File | Credits for step | Triangles | Width x height at 11 m | UV layers |
|---|---:|---:|---|---:|
| [7.5](A-7.5.glb) | 20 | 1,928,378 | 3.95 x 3.95 m | 0 |
| [T3](B-T3.glb) | 10 | 5,380 | 4.13 x 4.33 m | 0 |
| [T2.5](C-T2.5.glb) | 5 | 5,454 | 3.54 x 4.51 m | 0 |
| [T3 textured](D-Textured.glb) | 10 | 5,357 | 4.13 x 4.33 m | 1 |

[Certain] The last file contains one mesh and one material with base color, metallic/roughness and normal textures. The texture pass changed the triangle count. [35 px](Overhead-35px.png) and [70 px](Overhead-70px.png) approximate 1x and 2x with an illustrative 38 m jet at 120 px. These are Blender renders, not in-engine measurements. The initial Comparison.png is a rough orientation check. Review.png supersedes it.

[Likely] T3 is the preferred trial vehicle. The flagship has the clearest roof cannon but excessive geometry for this view. T2.5 produced a ladder-like boom. The yellow T3 needs a distinct cannon, front bumper inspection and body versus mirror measurements against the proposed 11 x 3 x 3.6 m envelope. Correct scale, forward axis and pivot in a separate working copy before comparison. Do not use raw dimensions. Verify wheel separation if animation is required.

[Certain] One sample per variant. Neither engine was tested. No production acceptance or redistribution rights audit. Keep the original Cairo 05 source separate.

## SHA-256 of original exports

- A-7.5.glb B525632E3A548A5717AA4CFAF6C778639FFE66E41095DCF94A64A84456FD2E02
- B-T3.glb C8C95223F3D16C6F2544ACF6DEBE69DA8EC8BAB77A222FC18139F3B736A90506
- C-T2.5.glb 0B2BC6489C4338C7D0A56B0C71EE29187E3BCC140CEEAB18E1613BC677C94DFF
- D-Textured.glb B12C73C1CCE0C76377A776B9D6091B013141C68F302502BD636396AD544D1FED