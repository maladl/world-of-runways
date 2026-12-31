# World of Runways | Visual direction v1.0

26 December 2026 · Cairo · Decision record and session handoff

[Certain] NerdyTazz approved the visual direction after comparing City v2 in daylight, clear night and daytime rain. This decision governs visual style in both experiments. Keep the [original handoff](../Runways-Handoff.md), START-HERE and earlier design revisions as history.

## Approved visual decisions

- [Certain] Cinematic miniature realism. Keep aircraft silhouettes clear and liveries distinct. Use realistic aircraft geometry, semi-realistic vegetation and cinematic lighting with restrained illumination at night.
- [Certain] Use photorealistic runway asphalt, sand and concrete. Preserve wear, aggregate and irregular desert variation. Rain should darken surfaces and show broken reflections while keeping aircraft, markings and alerts readable.
- [Certain] Strictly vertical orthographic camera. Preserve the wider Cairo 05 framing and apparent aircraft size at 1x. Allow inspection up to 2x. Show roofs only, without angled façades.
- [Certain] Use City v2's irregular street network, varied blocks and courtyards. Reject the repeating wave pattern and the angled City v1 camera. The neighborhood pitch is five-a-side. Use straight, parallel boundaries, symmetrical markings and a circular center.
- [Certain] Keep realistic proportions among aircraft, cars, minibuses and service vehicles. Airport travel distances remain compressed. Never derive scale from runway length.
- [Certain] Keep the interface separate, crisp and operational. Preserve critical data including wind. Flight status must remain understandable without color alone.

## Reference key

| Condition | Composition and lighting | Surface treatment |
| --- | --- | --- |
| Daylight | [06 cinematic](Previews/Cairo-06/06-City-v2-Cinematic-miniature-2560x1440.png) | [07 asphalt and desert](Previews/Cairo-06/07-City-v2-Photorealistic-2560x1440.png) |
| Clear night | [08 cinematic](Previews/Cairo-06/08-City-v2-Night-Cinematic-2560x1440.png) | [09 restrained light and texture](Previews/Cairo-06/09-City-v2-Night-Photorealistic-2560x1440.png) |
| Daytime rain | [10 weather visibility](Previews/Cairo-06/10-City-v2-Rain-Cinematic-2560x1440.png) | [11 wet pavement](Previews/Cairo-06/11-City-v2-Rain-Photorealistic-2560x1440.png) |

[Certain] These are concept references. The QHD exports were upscaled. The images vary in pitch geometry, apparent vehicle size and HUD content. Use the written decisions above where they conflict. Preserve all generations in versioned folders under Previews, including rejected concepts.

[Certain] [Cairo 05](Art/Blender/Cairo-05.blend) remains the editable source. City v2 and these corrections have not been implemented in that master. Preserve it and the FigCraft source.

## Decision boundaries and open work

- [Certain] D04 history stands. Godot is the baseline, Unreal the challenger. Compare both against the same frozen assets. Production engine selection, Technical Spike 01 execution and first-playable implementation remain separate decisions.
- [Certain] The user confirmed Meshy Premium. Credit use, uploads, purchases and installations have no approval in this record.
- [Certain] The agreed session split is engine learning and asset work in parallel, with this main session coordinating shared decisions. Keep the first engine comparison independent of Meshy.
- [Likely] Use measured lengths of selected models to set scale. A 38 m jet and 4.5 m car would give 14.2 pixels per car for a 120-pixel jet. This is an illustrative ratio. Exact model dimensions, scene units, export axes and budgets remain open.

## Proposed next checkpoint | Shared asset specification v0.1

[Likely] Problem and goal — Prevent the engine and art sessions from independently changing scale, framing or source files. Establish one reproducible reference before parallel implementation.

[Likely] Scope and plan — Inspect a copy of Cairo 05 after approval. Identify one jet and one ordinary car. Record dimensions, origin, forward direction, units, camera width and projected lengths. Define export names, material slots and a versioned manifest. Specify a geometrically drawn pitch and separate UI. Preserve the original sources.

[Likely] Acceptance — At 1x and 2x the projected car-to-jet length ratio should match the chosen physical ratio within one pixel of rounding. Check the pitch for parallel edges and a true circle. Confirm that both engine sessions can identify the same version and camera using the written specification. Flag any framing conflict before changing geometry.

[Likely] Next handoff — The engine session guides NerdyTazz through project creation and tests the same small Cairo scene in Godot then Unreal. The art session evaluates the pitch, vehicle scale and materials on a separate working copy. A Meshy service vehicle trial can follow explicit credit approval. Record setup effort and problems independently. No changes to the comparison assets during either run.

[Certain] This checkpoint is a proposal. No implementation approval is implied.
