# World of Runways | Project status v1.3

28 December 2026 | Dubai | Design review

**[Certain] Resume at owner review of the [first playable PRD v0.4](world-of-runways-prd-v0.4.md).** The [GDD v0.4](world-of-runways-gdd-v0.4.md) covers the wider game. The latest instruction was to incorporate the independent review and save status. Implementation awaits sign-off. No game code, installations, repository setup or asset purchases were part of this revision.

## Decision record

| Topic | Position at this checkpoint |
| --- | --- |
| Engine | [Certain] D04 originally selected Godot, then reopened for paired trials. [Likely] Proceed on the Godot 4.8 .NET and C# design basis. Retain both prototypes. Stop routine comparisons. |
| Rationale | [Likely] The overhead camera limits the value of some richer rendering features. Faster solo iteration and headless simulation tests matter across every airport. The strongest remaining risk is the work required to make Godot lighting and weather convincing. |
| Independent review | [Certain] Claude recommended Godot, scoring it 84 against Unreal's 71 with subjective weights. It left handheld performance unscored. Engine roadmap speculation and projected sales are excluded from this decision. |
| Platforms | [Certain] [Option B](PLATFORM-DIRECTION-v1.0.md) remains the owner record. Windows PC via Steam first, later Android and iOS phones and tablets, adaptive UI and graphics, optional assistance for everyone. [Likely] Make later ports conditional. Ask explicitly before changing that commitment. |
| Product | [Certain] 75% traffic control and 25% management. Keep [Cairo-06](VISUAL-DIRECTION-v1.0.md), the vertical orthographic camera and 1x to 2x zoom. Cairo is the development map and a mid-career airport. |
| First playable | [Likely] One short traffic problem first. Then two abbreviated operational days and one investment before the post-midnight charter surge. Validate immediate decisions, understandable outcomes and the link to ownership. |

## Evidence worth retaining

- [Certain] The [Godot lab](../world-of-runways/godot/world-of-runways/project.godot) uses the standard editor and GDScript. Departure, landing, taxi, selection and lighting are demonstrated. The [Windows release exercise](Trials/Cairo-01/Godot-12/README.md) is separate. Its high offscreen throughput cannot predict normal gameplay.
- [Certain] The [Unreal 5.9 lab](../world-of-runways/unreal/WorldOfRunways/WorldOfRunways.uproject) includes L_Cairo and BP_Aircraft. The [departure study folder](Trials/Cairo-01/Unreal-Departure-01) includes [flight samples](Trials/Cairo-01/Unreal-Departure-01/Departure.csv). The 17 timeout warnings across three editor logs warrant attention. Their cause and effect on a shipped build remain unproven.
- [Certain] Use only the corrected [57-second video](Trials/Cairo-01/Unreal-Departure-01/SunCheck01/Cairo-Corrected.mp4), [stills](Trials/Cairo-01/Unreal-Departure-01/SunCheck01/Compare.html) and [reproduction notes](Trials/Cairo-01/Unreal-Departure-01/SunCheck01/README.md) for the lighting review. The original capture loop rendered before the Godot sun transform updated. Flushing it matched normal frames at golden hour and night. Daylight stayed unchanged. Flight timing matches, lighting settings differ, and the video cannot measure FPS.
- [Certain] The [asset specification](ASSET-SPECIFICATION-v0.2.md) and [previous status](PROJECT-STATUS-v1.2.md) retain source and trial details. Keep the shared kit. Material slot reordering and independent livery changes still require a production import test.

## Review queue

1. [Certain] Confirm the proposed stack and platform amendment separately. Confirm the performance targets, two-day scope and player success criteria. The full list is in the PRD.
2. [Certain] Before the traffic prototype, settle D06 incident consequences and warning authority, flight commitment and separation rules, and D17 closure and diversion exceptions. Before day two, settle clock handovers, financial penalties and work-order rules.
3. [Likely] After approval, confirm the repository root and Git/LFS coverage. The installed SDK inventory included .NET 10.0.400. Verify the .NET-enabled Godot editor and matching export templates. Preserve the existing labs. Begin with one headless encounter and a Windows export.
4. [Guessing] Timebox the density and visual risk check to two weeks once a testable scene exists. Run the PRD workloads on the external GPU and the undocked Radeon 890M. Compare day, night and wet surfaces with the visual references. Report frame times, memory and input readability. Treat 50 aircraft as synthetic load. No busy handheld result or matched Unreal release measurement exists yet.
5. [Likely] Reopen engine selection only for a reproduced blocker after profiling or a major change in camera or launch requirements. Before commercial release, review naming, asset rights, licensing and store disclosures.

## Document locations

[Certain] The canonical v0.4 drafts are in C:/claude/vault-outbox/game-ideas/drafts. Matching review copies are beside this note. Preserve v0.3, earlier checkpoints and the comparison projects. The [new resume note](START-HERE-v1.4.md) replaces the earlier instruction to begin the engine lab.
