> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. This document is a historical reference. Its resume instructions are superseded.

# World of Runways  /  Decision status
30 December 2026 · Airport Director · After aircraft review batch 01

[Certain] **Design review continues.** The first playable and Iteration 01 still need sign-off. Cairo and engine experiments exist. The 12 new illustrations are candidates for review. No candidate has been selected or turned into a game model.

[Certain] [Open the aircraft comparison](Art/Aircraft/Review-01/Review.html) · [Manufacturer briefs](Art/Aircraft/Review-01/Briefs.md) · [24-aircraft tracker](Art/Aircraft/Review-01/Fleet.csv) · [Production notes](Art/Aircraft/Review-01/Production.md)

[Certain] This snapshot uses the [visual record](VISUAL-DECISIONS-v0.1.md) through 5.9 and [technical record](TECHNICAL-DECISIONS-v0.1.md) through D10 for later decisions. The [PRD](world-of-runways-prd-v0.4.md) and [GDD](world-of-runways-gdd-v0.4.md) remain shared drafts. The tables distinguish approved direction from unresolved work. A decision does not establish implementation or test results.

## Resume points

[Likely] **Art** — Compare AC01-C against AC08-C first. Look for rounded versus angular tips at small size. Review AC02-A and AC12-A next. Then finish specialist names. Defer wider generation until the first shapes hold up.

[Likely] **Technical** — Resume D10 with a quiet shift and a busy shift. Decide how to compare efficiency fairly when flight demand differs. Then define passenger and airline satisfaction, zero patience, payouts, failure and appointment objectives. Preserve the separate owner-led Godot session.

[Likely] **Scope risk** — The 16 locations, 24 aircraft and 28 airlines describe the intended game. Testing every aircraft with every airline would imply 672 combinations before special flights. Define a compatibility list before painting. Use a small Cairo subset to prove traffic decisions and upgrade effects.

## Product and progression

[Certain] Recorded direction and remaining decisions from the GDD decision register and later D10 record.

| Area | Decided | Open or proposed |
|---|---|---|
| Core | About 75% real-time air traffic control and 25% management. Direct traffic during shifts and invest between days. Cairo first in development, mid-career in play. | Prototype success criteria, exact test waves and scope. |
| Career | Appointments with objectives. Linear introduction then at least two similarly difficult offers with different conditions. Transfer to advance. Completed airports can continue in Endless. | Objectives, difficulty curve, promotion requirements, transfer details and introductory map. |
| Endless | Develop one airport and choose the starting season. | Long-term goals, balancing, save details and failure handling. |
| Performance | Spendable funds plus separate efficiency, passenger satisfaction and airline satisfaction. No traditional points in Career or Endless. | Fair comparison, formulas, weights, delayed flights, effects, revenue, costs, replay and failure thresholds. Competitive scoring is a possible future feature only. |
| Calendar | Seven rolling days, week number, weekday, local time, seasonal context and local demand patterns. Career sets the season. Planned events give notice. | Clock pacing, handovers, unfinished flights and overnight parking. |
| Construction | Commission work between days in predefined zones. Projects consume operating hours and may disrupt traffic. Queue compatible work. One crew initially, more unlockable. | Funding, prerequisites, cancellation, minimum operating capacity and costs. |
| Events | External demand and emergencies require a response. Diplomatic requests affect rewards. Local weather affects operations. | Frequency, stacking, specific city scenarios, weather values and effects on performance indicators. |

[Likely] The first playable draft proposes two Cairo operating days. Test whether a player spots a conflict, makes a departure decision and sees how an investment changes the next day's charter rush. Gate capacity, radar and recovery facilities are proposals for comparison. No two-day fixture or smaller iteration has been signed off.

## Aircraft operations and consequences

[Certain] These are target rules. Tuning and exceptions remain open where indicated.

| Area | Decided | Open |
|---|---|---|
| Arrival | Default runway and approach. Player manages spacing, overrides runway, drags a temporary diversion, or selects Slow, Normal or Fast. Speed choice persists through loops. No fixed loop limit beyond fuel. | Command latency, route endings, go-around mechanics and exact maneuver limits. |
| Commitment | Altitude, speed and maneuverability determine a hidden cutoff. Runway, drag and speed then lock. Aircraft manages final speed. | Equations, low-altitude transitions, closures during commitment. |
| Fuel | Inbound only. Speed and model influence burn. Low fuel warns, critical declares mayday. At zero before commitment attempt nearest reachable open runway, or lose aircraft if none. After commitment continue assigned attempt. Touchdown ends fuel pressure. | Burn rates, reserves, thresholds, reach calculations and recovery consequences. |
| Taxi | Automatic routing and steering. FIFO merges. Both directions stop at active runway crossings. Clear each aircraft individually, even on an empty runway. A blocked exit can strand a cleared plane on the runway. | Opposing traffic, protecting arrival exits, geometry and routing test. |
| Departures | Player assigns runway. Alignment locks reassignment. Line Up waits for Takeoff. A waiting aircraft may vacate if feasible, return to its assigned runway and join the back. Emergency closure during return permits reassignment to another open runway. | Closure while still on runway, acceleration cutoff and exceptional cases. |
| Patience | Starts when service finishes. Continues through gate wait, taxi, queues and roll until liftoff. Reassignment and vacating retain elapsed pressure. | Drain rate and zero-patience outcome. |
| Service | Staffing, upgrades and availability affect turnaround. Vehicles visualize work. Size changes speed and service time. | Class values, per-model overrides and animation anchors. |
| Runways | Any aircraft can use any open runway. Sharing and opposite directions are legal. Occupancy alone does not block a clearance. Emergency recovery closes the entire runway until reopening. | Collision geometry, incident costs, retry versus recovery, closure exceptions and stacking. |
| Warnings | Advisory after clearance. Highlight both aircraft for predicted conflict within bounded speed-dependent range. No automatic veto. Expert hides predictive warnings while mayday and closure alerts remain. | Easy 8 s, Normal 5 s, Hard 2 s are trial values only, measured to last effective command. Prediction horizon, limits, time basis, impossible cases and styling unresolved. |

## Art, places and brands

[Certain] [Visual direction](VISUAL-DIRECTION-v1.0.md) · [Inventory](ASSET-INVENTORY-v0.2.md) · [Aircraft register](AIRCRAFT-ASSETS-v0.1.md) · [Home airline names](AIRLINE-NAMES-v0.1.md)

| Area | Decided | Open |
|---|---|---|
| Camera and materials | Vertical orthographic 3D, Cairo-05 framing, 1x–2x, City v2 cinematic miniature realism, realistic relative vehicle sizes and compressed travel. Photoreal pavement and sand, restrained night light, broken wet reflections. | Final materials, moving shadows, weather transitions, quality tiers and native-size tests. |
| City life | Distinct places with adapted geography. Occasional local stories have no operational effect. Relevant completed upgrade plus sustained demand unlock nearby growth. City manages projects and animates construction. | Specific plots, demand thresholds, stages, event budgets and first-playable subset. |
| HUD | Preserve wind and cues beyond color. Inbound runway number disappears at touchdown. Outbound number plus takeoff icon from terminal departure fades at liftoff. Players judge ordinary occupancy by sight. | Fade duration, alert appearance, HUD hierarchy, small screens and night rain tests. Extra badge colors and icons are a fallback. |
| Fleet | AC01–AC24. Six geographically neutral makers. Original designs with realistic traits. Special flights use separate presets. | Working names Aerivenn, Gravarden, Cirrenza, Silquenne, Ternborne and Atlastrum. Shapes, dimensions, reuse, masks and pivots unapproved. EX01 optional. |
| Airlines | 15 culturally named home carriers plus 13 specialists. Three low-cost and two each regional, premium, charter, cargo/express combined and private aviation. Home carriers cover long-haul visits. Mix service-based and independent names. | All 13 specialist names, ID mapping, airline-to-aircraft assignments, logos, liveries and commercial clearance. Check Horus against EgyptAir before branding. |
| Pipeline | Blender for editable final aircraft and modular buildings. GLB exports. Selective Meshy drafts for suitable service vehicles. | Cleanup time, tooling value, spending, production schedule, staffing and backup verification. No Meshy used for this review. |

[Certain] Destination and home carrier crosswalk. The Azores airport choice and exact layouts remain open. Miami and New York share one carrier.

| Map | Destination | Home carrier |
|---|---|---|
| CT01 | Cairo | LV01 Horus Airways |
| CT02 | Azores | LV03 Azulejo Skies |
| CT03 | Barcelona | LV06 Saffron Arc Airlines |
| CT04 | Tromsø | LV07 Fjordlight Air |
| CT05 | Innsbruck | LV15 Alpine Waltz Air |
| CT06 | Singapore | LV16 Orchid Straits Airways |
| CT07 | Hong Kong | LV17 Lantern Wake Airways |
| CT08 | London | LV13 Heather Crown Airways |
| CT09 | Miami | LV14 Sequoia Crest Airways |
| CT10 | Dubai | LV18 Dune Airways |
| CT11 | Tokyo | LV19 Momiji Arc Air |
| CT12 | Rio de Janeiro | LV20 Arara Wing Airlines |
| CT13 | Nice | LV21 Mistral Bloom Airways |
| CT14 | Auckland | LV22 Kauri Dawn Airways |
| CT15 | New York | LV14 Sequoia Crest Airways |
| CT16 | Riyadh | LV23 Najd Crest Airways |

[Likely] The proposed fleet split is 14 base models, seven edits and three shared configurations. AC01 could support AC06, AC10 and AC11. Validate before multiplying work. Specific location events such as whale tours and the Riyadh wrestling show remain proposals.

## Engineering and delivery

[Certain] Current technical record and outstanding verification.

| Area | Decided | Open |
|---|---|---|
| Runtime | Godot 4 and GDScript. Simulation owns movement, routes, fuel, conflicts and incidents. Scene nodes submit commands and present state. Owner operates the editor one step at a time. | Iteration PRD, movement endpoint details, step timing, renderer, deterministic replay and integration tests. |
| Data | JSON for layouts, runway specs, schedules, aircraft performance, weather, economy and progression. Godot resources for visual assets, lighting, animation, audio and effects. | Schemas, validation, data exchange and version handling. |
| Saves | Career automatic shift checkpoints, mid-shift suspend and resume in first playable. Rolling crash recovery every 30 seconds and on backgrounding. No manual rollback slots. Version saves from the start. Migration required before public launch. | Atomic writes, corruption and restore tests, prototype compatibility and cross-device support. |
| Platforms | Windows Steam first. Measure undocked Legion Go 2. A 60 FPS miss alone does not block the two-day prototype. Design for touch, shared complexity and scalable visuals from day one. | Actual budgets, minimum hardware, mobile decision after PC results and device trials, consoles, price and release date. |
| Delivery | Local core tests before merge. Heavier milestone checks. Private GitHub with LFS for large game binaries and separate backed-up editable originals. | Active working copy and Boss migration, repository setup, enforcement, off-PC coverage and restore test. Independent reviews planned after technical review. |

## Reconcile at the next shared revision

[Certain] Older entries still mention C#/.NET, an unconditional mobile path, score deductions and best-score payouts, an open launch count, and eight extra operators including LV09 long-haul. Later decisions supersede these. Horus replaces Lotus. Do not assign LV09 a new role or convert points to money automatically. The authorization for this concept batch is limited to the twelve studies and preparation. No implementation, asset purchases or further generation are approved.
