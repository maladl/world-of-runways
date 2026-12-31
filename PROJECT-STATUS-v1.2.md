# World of Runways | Decision checkpoint
26 December 2026 · After the Meshy verdict · [Resume](START-HERE-v1.3.md)

## Settled direction

[Certain] The Airport Director experience targets 75% real-time air traffic control and 25% management. Cairo is the first development map and a mid-career appointment. Automatic arrivals permit player intervention. Actual separation determines contact. The runway is bidirectional. Airport improvements are commissioned between days. The broader design includes regional seasons, a rolling seven-day calendar and fictional airlines.

[Certain] The [visual lock](VISUAL-DIRECTION-v1.0.md) specifies cinematic miniature realism, photographic asphalt, concrete and sand, true vertical orthographic viewing at 1x to 2x, realistic movable-object scale, City v2 streets, a five-a-side pitch and separate UI. The engine kit is a reduced Cairo 05 test scene. It does not implement the City v2 redesign or the final weather, lighting and HUD.

[Certain] D04 is under reassessment. Godot is the baseline and Unreal the challenger. Both are required. Unity is outside the comparison. The first playable PRD v0.3 remains a draft for separate sign-off. Keep the GDD and PRD under C:\claude\vault-outbox\game-ideas\drafts unchanged. The comparison has no authority to change collision, economics, campaign or release decisions.

## Meshy verdict and evidence

**[Likely] Retain Meshy as an optional source of draft geometry and textures. Keep Blender as the editable production master.** The user leans toward Meshy where it handles substantial work. Subscription renewal and permanent adoption remain open. No automatic renewal action was requested or taken.

| Category | Observed evidence | Recommended use |
| --- | --- | --- |
| Fire truck | [Certain] T3 textured body 5,357 triangles, three 2K maps, separate 220-triangle cannon added in Blender. | [Likely] Use Meshy for service vehicle starts. Inspect mirrors, stripe distortion and bumper. Wheels are integrated. |
| Aircraft | [Certain] Cairo NL204 has 401 triangles and 36.09 m span at 38 m length. Meshy 7.5 has 483,938 triangles. T3 added nacelles and gear. T2.5 span measured 30.58 m. | [Likely] Keep NL204 for both tests. Improve its simplified side profile in Blender later. |
| City | [Certain] Three T3 samples differed in height. The mixed-use mesh includes stray objects. | [Likely] Build modular footprints in Blender. Keep the apartment as a design reference. Test selected rooftop props later. |
| Materials | [Certain] Truck textures survived Blender import. The airport uses two embedded color images. | [Likely] Retain usable maps. Trial MaterialCraft for shared surfaces, TextureCraft for corrections and masks, VectorCraft for precise graphics. These workflows still need production validation. |

[Certain] [Truck](Trials/Cairo-01/Truck-v2/Side.png) · [Jet comparison](Trials/Cairo-01/Jets/Review/Comparison.png) · [Buildings](Trials/Cairo-01/Blocks/Compare.png) · [Full measurements and caveats](Trials/Cairo-01/README.md). Only one generation per variant. No measured manual baseline. The proposed 30% active-time saving remains unproved. Record generation, waiting, cleanup and comparable manual work separately before deciding whether to renew. Check asset rights before shipping.

## Credit ledger and operations

[Certain] [First trial](Art/Meshy/VEH-ARFF-001/manifest.json) used 45 of 60. [Six follow-up jobs](Trials/Cairo-01/Receipts.json) used 65 of 95, comprising 35 aircraft and 30 buildings. Total 110. Last connector reading 2,990 after starting at 3,100. The earlier Desktop Agent reading differed. Recheck before future spend. No outstanding jobs or new credit allocation. No reason to regenerate the same assets.

[Certain] Direct Meshy connector and background Blender were validated. Use those in preference to desktop control. The engine test does not require Meshy. Keep the main session for the comparison. Split art and engine work later if useful.

## Open decisions

- [Certain] Engine selection, user editor experience, performance and asset reimport in both engines are unmeasured.
- [Likely] Close the comparison with a joint decision or one focused follow-up. Avoid another general asset exploration phase.
- [Certain] Before gameplay implementation revisit the v0.3 PRD, flight-control details, D06 collision outcome and warning authority, D17 closure and diversion exceptions. No gameplay build is implied by this checkpoint.