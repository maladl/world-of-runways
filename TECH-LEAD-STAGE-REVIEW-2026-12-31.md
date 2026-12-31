> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. Earlier resume instructions below are historical.

# World of Runways | Cairo stage review | 31 December 2026

[Certain] Planning review only. [Technical checkpoint](TECHNICAL-DECISIONS-v0.1.md) takes precedence for Level 1. [Art checkpoint](ART-RESUME.md), [trial PRD](CAIRO-COMPATIBILITY-TRIAL-PRD-v0.1.md) and [inventory](ASSET-INVENTORY-v0.3.csv) define the art inputs. [First playable v0.4](world-of-runways-prd-v0.4.md) supplies candidate tests pending reconciliation. No new approvals.

## Readiness

- [Certain] Cairo is first in development. Three models, five airlines, maximum ten active. No lab reuse or temporary game geometry. The earlier no-art Iteration 01 and proxy traffic proposal cannot define this level. Career discussion is parked.
- [Certain] Godot and GDScript, simulation separated from presentation, Windows Steam first. The inspected Godot scenes demonstrate motion and lighting. The Windows exercise measured offscreen rendering. No evidence here of a playable traffic loop or busy undocked result.
- [Certain] Trial scope 9.10 is closed. PRD approval and execution permission remain pending. Bulk work requires a reviewed pass and separate approval. Aircraft studies and specialist naming remain parked. Earlier hour estimates are obsolete.
- [Certain] v0.3 has 275 release rows plus two optional rows and one fixture. Historical assignments now total 18 traffic, 49 slice, 65 alpha, 101 beta, 11 polish and 31 open (13 specialists, 16 towers, two tug-related entries). The older plan uses 51/67/103/14 after traffic. The bar is required in the trial despite its open legacy phase. A row is neither a finished asset nor an effort estimate.

## Proposed lock sequence

[Likely] Freeze the scope of one stage before authoring. Close it only after its evidence is accepted. Carry forward the exact approved revisions. The steps below are cumulative proposals. T is an independent art qualification, separate from gameplay iteration numbering. Only T has owner-confirmed content scope. The level fleet totals are confirmed across the whole level.

### 0 | Level brief and physical layout

[Likely] First choose AC01, AC02 and AC12 to expose stand, propeller, turn and runway differences. AC06 instead of AC12 may reduce original modeling through AC01 reuse but tests less size variation. Reuse is unproven. Select five identities and list each allowed aircraft/airline pairing. Start with five paint fits, one per airline, covering all three aircraft with two operators sharing AC01. Add fits only for required routes. Agree what counts as active and what happens at capacity.

[Likely] Approve the player decision and end condition. Proposed test is whether the player can release a departure safely under arrival pressure and improve the next wave through a planning choice. Decide whether the two-day scenario belongs in Level 1. Agree service visibility, incidents, weather, time of day, audio, UI and camera coverage. Record explicit exclusions.

[Likely] Tech supplies dimensioned CT01 drawing, gate count and spacing, stand compatibility, nose stops, taxi and service paths, elevation, clearances, future expansion edges and tolerances. Art supplies dimension ranges for all three aircraft, door, wheel, tow and exclusion geometry, GS01 and TM03 limits, roof plan at both zooms. Test the largest envelope on paper before terminal detail. No modeling implied. Resolve the AC02 propeller/cockpit and AC12 body proportion review before freezing their dimensions.

[Likely] Close AP02–04 with units, axes, pivots, named anchors, GLB round trip, material roles and thresholds. Add ownership, rights, backups, export revisions and task estimates. Verify active working copy before setup. Approve the level brief, then review the trial PRD and execution separately.

### T | One-stand Cairo compatibility

[Certain] Required coverage is limited CT01, one AF03 stand, complete initial LK01 terminal with TM02 bays, AC01, GS01 and detachable bar, crewed AN02, TM03 and bridge-only AN09, FX01 pavement, FX02 test paint and the one-metre heading fixture. Track TM01 within LK01. Resolve crew rig, uniform, grip, walking and signaling needs under AN02 with WK01, AN04 and AN08 as candidates. AN01 is a linked dependency to review. No passenger boarding or baggage cycle.

[Likely] Use measured work-in-progress versions of the same masters within the trial. Complete the initial terminal before joint testing. Check fit before aircraft and tug finishing. Require all six PRD checks on finished revisions including invalid cases, dry/night/wet pavement, reimport and rebuild. Capture both zooms. Record separate acceptance for terminal, aircraft, tug, crewed motion, bridge and joint result. A test timeline proves neither live operation nor compatibility with the other aircraft.

### 1 | Playable departure candidate for Iteration 01

[Likely] Reuse accepted T assets after authorization. Extend CT01 and AF03 to the visible playable area. Add EN01, AF01–05, FX01 beyond the sample, AN01 departure motions, first approved AC01 livery, FX03, UI01 and relevant UI02 cues. Include real camera, daylight setup, selection, hold, cancel, blocked-command feedback, routes, hold points and runway boundaries. Add tower OP01 / CT01 here if visible. Decide every visible edge before signing scope.

[Likely] Start connected. Select a departure, disconnect bridge, push back, taxi, hold and clear for takeoff. Simulation owns timing and readiness. Test a blocked path, cancellation and a repeatable successful run. Confirm crew clear and bridge stowed before movement. Retest at both zooms. If too large for one iteration, split at the hold point and defer runway-only assets to the next approved step.

### 2 | Arrival conflict and fleet

[Likely] Add remaining two models and four airline identities, approved FX02 fits, per-model AN01 and ground handling, compatible stands, exits and service paths, approach and go-around routes, fuel, warning, closure and incident states (FX03–04, UI01–02). Verify bridge/tug fit per model or approve an alternate procedure. Bring forward GS06–07 and relevant AN09 if remote boarding is required. Add AF06 and FX05 for night scope. Provide traffic schedules, model performance, occupancy geometry and alert sounds if used.

[Likely] Run a seeded arrival against a queued departure. Compare release and hold, test a blocked exit and an invalid order, and repeat with ten active aircraft. Verify tail clearance, warning readability, distinct liveries and deterministic replay. Check the next arrival at the cap. No automatic certification of heavy operations from T.

### 3 | Turnaround and management consequences

[Likely] Lock only the following packs selected by the level brief. Pull any required pack earlier if a prior stage exposes it. Each visible operation needs complete real assets, phase transitions and failure feedback.

| Candidate feature | Added assets and data | Acceptance evidence |
|---|---|---|
| Ground services | GS02–05, WK02, AN03, service paths and occupancy, fueling motion and operator if shown, PE01–02 and AN08 if passengers visible | A gate returns to use without overlapping vehicles or stuck traffic |
| Upgrades | Additional TM02/03, AF03, OP02 radar, OP03 rescue station as chosen, AF07, CW01–02, WK03, AN06, UR07, AN10, FX08, UI04, costs and build states | A completed upgrade changes the same next-day wave |
| Incident response | ER01–03, WK04, AN07, FX10, closure states and recovery rules | A closure has a legal response and reopening condition |
| Planning and saves | UI03, forecast, event and offer data, airline marks, accounts, shift report, save/resume, recovery and error screens | No duplicated flights, revenue or build progress after reload |
| Cairo presentation | Visible LK01 streets, TM04, tower, BL01–03, UR01–04, RD01–04, AN05, EN02–03, ST01, FX06–07 as scoped | Review camera edges, weather and lighting at both zooms |

[Certain] First playable persistence decisions include automatic shift checkpoints, voluntary mid-shift suspend and recovery every 30 seconds and on backgrounding. Confirm the first playable boundary before assigning these tests to an iteration.

### 4 | Cairo acceptance

[Likely] Freeze a complete scenario manifest. Include UI states, icons, fonts and licenses, audio and volume controls if scoped, imported materials, lighting, scenario data, tests and export settings. Resolve missing IDs and conditional packs explicitly. Verify a clean Windows export, replay and save parity, 1x/2x at 16:9 and 16:10, and busy undocked Legion Go 2 timings. Log misses and decisions. A 60 FPS miss alone is not a prototype veto. Require owner acceptance before scaling.

[Likely] After Cairo, create destination-specific manifests for Azores, London and Miami before the remaining 12 sites. Validate heavy and cargo variants before bulk family reuse. Move first-time geometry risks out of polish. Keep later allocations provisional.

## Evidence required for each lock

[Likely] For every stage record the signed PRD, asset ID and exact subset, quantity/variants, dependencies, responsible role, source and export revision, rights, runtime binding, acceptance test, observed result, defect and owner decision. Distinguish scope agreed, approved to build, integrated, verified and accepted. Missing mandatory evidence keeps the stage open. Reopen affected checks when an anchor, material, gameplay rule or camera changes.

[Certain] Resume with fleet selection. No model IDs or pairings selected yet.
