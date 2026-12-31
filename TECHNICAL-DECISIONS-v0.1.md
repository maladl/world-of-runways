> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. Earlier resume instructions below are historical.

# World of Runways | Technical decisions v0.1
30 December 2026 | Technical session paused | Iteration 01 on hold

## Resume here | Level 1 aircraft selection | 31 December 2026

[Certain] Owner clarified the goal is one playable level from the 16 destinations to explore gameplay, mechanics and actual game assets together. The one-aircraft limit is withdrawn. Decide active aircraft and distinct models separately. No lab asset reuse or temporary geometry. The art session owns visual direction. Preserve comparison labs for reference.

[Certain] Cairo comes first in development. Career order is a separate decision. The stand-to-holding-point exercise and prior asset list were proposals. Level scope, iteration breakdown and PRD sign-off remain open. Trial and bulk production approvals are unchanged.

[Certain] Owner selected C for Level 1. Three distinct aircraft models, five airlines and at most ten simultaneously active aircraft. This is the Level 1 target. Iteration 01 scope, model IDs, airline identities and model-livery pairings remain open.

[Certain] Resume with one question. Which three aircraft should Level 1 use? The previous C selection confirmed fleet size only. No combination has been chosen.

- A. AC02 regional turboprop, AC01 medium narrow-body and AC12 heavy passenger jet.
- B. AC02, AC01 and AC06 long narrow-body.
- C. AC01, AC09 long-range wide-body and AC10 medium freighter.
- D. Custom selection from the 24 aircraft.

[Likely] Recommend A for contrasting handling and stand requirements. AC12 would need earlier art scheduling. After model selection, decide airline and livery coverage, confirm the playable loop, then prepare the art handoff and Iteration 01 PRD for approval. Keep the Career discussion parked.

## Career discussion checkpoint | D06.1 | Career safety retries

[Certain] Owner selected D. The selected difficulty determines the retry allowance for qualifying Career safety incidents under D10.25.

[Likely] Next cover dismissal consequences and career objectives. Retry counts, reset timing and checkpoint selection remain open.

[Certain] Other open items include the financial recovery threshold, payment rates, commercial revenue formula, penalty tuning, minimum airline history, weighting, warning time at each speed and commands during pause. See the final entries for D06.1 and the Art Bible review handoff.

## Earlier implementation checkpoint
[Certain] Owner agreed to learn by building in small iterations. Confirm the ground movement end goal below before breaking it into iterations or revising the PRD. Include problem, success criteria, scope, constraints, plan and open questions. Make the limited exception to the broader PRD prerequisites explicit. The approach is agreed. The iteration scope and production PRD still need sign-off. No implementation started in this session.

[Likely] Proposed Iteration 01 goal — select one aircraft at Cairo, issue a destination command and see it move toward the destination. Keep movement rules separate from scene and input code from the first movement exercise. Test movement independently. Resolve collision, commitment and diversion rules before implementing those systems.

[Certain] Owner is learning from zero and operates Godot. After iteration approval, guide one step at a time, wait for each result, explain concepts as needed and record lessons. Godot with GDScript remains settled. Keep backup coverage parked for workflow setup.

[Certain] Boss migration remains unverified. Check the active working copy and its instructions before project setup. Stay out of the protected shared copy. Preserve both engine labs, keep shared drafts read-only and visual review separate. See [session boundaries](START-HERE-v1.5.md). No repository setup, uploads, installs, purchases or asset generation authorized by this checkpoint.

## Owner record
[Certain] Windows Steam first. Mobile delivery is conditional under the amendment below. D04/D05 confirmed by the owner on 28 December 2026. Use Godot with GDScript. This supersedes the C# and .NET proposal in the shared drafts. Simulation and presentation are separate from the first traffic prototype. PRD and implementation remain pending.

## Simulation boundary
[Certain] Owner selected B on 28 December 2026. Keep simulation rules in GDScript separate from scene nodes, drawing and device input. The simulation owns aircraft movement, fuel, routes, conflict detection and incidents. Scene nodes submit orders and display simulation state. GDScript retains the Godot runtime dependency.

[Likely] Use one set of rules for prediction and resolution. Run replay tests in headless Godot.

## Evidence
[Certain] PROJECT-STATUS-v1.3.md and Trials/Cairo-01/Godot-12/README.md document a GDScript Windows exercise with offscreen timings. Unreal-Departure-01/SunCheck01/README.md documents corrected offline capture with different lighting. These trials have no busy handheld result or comparable packaged engine timings.

## Shared proposals from PRD and GDD v0.4
[Likely] Meters and seconds, vertical 1x to 2x. Test 2560 x 1440 high and 1920 x 1200 medium. Preserve traffic, weather timing and warnings when reducing reflections, shadows and particles. Check day, night and wet conditions. Start with up to four airborne arrivals, two stands and one departure. Explore 10 to 20 visible aircraft separately. 50 simulated is stress only.

## Dependencies and proposed verification after authorization
[Certain] Earlier checkpoint listed D06 warning authority as open. The 29 December handoff settles advisory warnings below. Incident outcome, separation, commitment and D17 exceptions remain open.
[Likely] Verify editor, templates and runtime compatibility. Test one encounter headlessly and in a Windows export at 30, 60 and 120 render FPS. Require identical event order and final state on the same build. Verify GDScript project exports and equivalent orders on real Android and iOS devices early. Review handheld targets, data, saves, toolchain and budgets separately.

## Handheld milestone decision
[Certain] Owner selected B on 28 December 2026. Measure performance on the undocked Legion Go 2, profile misses and address bottlenecks. Missing 60 FPS alone does not block the two-day gameplay prototype. PRD v0.4 proposes 1920 x 1200 medium on Radeon 890M. No minimum release frame rate was set.

## Mobile delivery decision
[Certain] On 28 December 2026 the owner selected B in the mobile commitment review. This supersedes the release commitment in PLATFORM-DIRECTION-v1.0.md, also called Option B. Design for Android and iOS phones and tablets from day one with shared simulation, equal gameplay complexity, optional assistance everywhere, adaptable UI, touch-compatible controls and scalable graphics. Decide whether to release on mobile after reviewing PC results and testing real devices. Carry this amendment into the next shared revision. Release thresholds remain open.

## Independent review
[Certain] Owner plans independent reviews by Claude and Agy after this technical review is complete. Neither has been requested yet.
[Likely] Give both the same decision table, evidence, open questions and verification plan. Collect each assessment before sharing the other. Reconcile findings with the owner before revising decisions.

## Game data architecture
[Certain] Owner chose C, hybrid. JSON holds operational layouts, runway specifications, schedules, aircraft performance, weather scenarios, economy and progression. Godot resources hold models, materials, lighting, animations, audio and visual effects.
[Likely] Use stable IDs and versioned data. Check required fields, duplicate IDs, broken references and alignment of runway endpoints with visual markers. Keep operational geometry authoritative in JSON.

## Career save policy
[Certain] Owner chose B for Career Mode. Save automatically at shift boundaries and allow mid-shift suspend and resume. Players cannot create manual rollback points. Designated incident retries remain subject to D06. Endless Mode save policy is open.
[Likely] Test that resuming matches uninterrupted play for traffic, warnings, fuel, weather, construction and money. A stale suspend save must not let players undo later decisions.

## First playable persistence scope
[Certain] Owner selected B directly. Include both automatic shift checkpoints and mid-shift suspend and resume in the first playable. PRD sign-off and implementation remain pending.
[Likely] Keep same-seed retry in the initial traffic exercise. Use one versioned simulation snapshot for both save paths from the first persistence milestone in the two-day prototype. Capture at a completed tick, including random state, accepted pending orders, timers and incident state. Rebuild presentation from restored simulation data.
[Likely] Verification: suspend with an active conflict warning, a pending order and a job near completion. Restart the game and resume. Feed identical subsequent commands to resumed and uninterrupted runs on the same build. Require identical event order and final state, including balances and job completion count. Verify that a failed write preserves the last valid save and a completed shift supersedes its suspend point.

## Crash recovery
[Certain] Owner confirmed B for state and C for crash recovery in the first playable. Keep automatic shift checkpoints and deliberate mid-shift suspend and resume. Update a rolling recovery save every 30 seconds and when the application enters the background. Recovery does not add player-selectable rollback points.
[Likely] Measure 30 seconds in real time during active play. Use the same snapshot format for all paths. On background notification, request an immediate save. Do not rely on that write completing before termination. Keep the previous valid snapshot until the replacement succeeds. On restart, load the newest valid state for the current run and reject superseded recovery points.
[Likely] Verify periodic and background saves, interrupt a write in a test profile and check fallback to the previous valid snapshot. Measure displayed frame times during autosaves on handheld. Confirm no duplicate charges or completed jobs after recovery.

## Save compatibility
[Certain] Owner selected B. Version saves from the first implementation. Development builds may reject incompatible saves. Migration support is required before public release. This does not promise migration of every prototype save.
[Likely] Preserve unsupported saves and explain the incompatibility. Test that loading an unsupported version leaves the original file unchanged and that a supported migration preserves traffic, balances and job progress. Define supported versions before public release.

## Automated testing
[Certain] Owner chose B. Core tests must pass before merge. Reserve heavier validation for milestones. Checks run locally. See the source control decision below.
[Likely] Run simulation, data validation, save round trips and targeted regressions locally on each change. Require a passing result on the proposed merge state. Run full-day replays, interrupted writes, Windows export and launch, and performance checks locally at milestones. Use the actual target hardware for performance. Keep test data, reports and builds local.
[Likely] A local merge script can enforce checks within that workflow. Direct Git operations can bypass it. No production Git root or enforcement mechanism selected.

## Source control
[Certain] Owner selected B. Run automation locally and use a private GitHub repository for version control. This design decision does not authorize repository creation, uploads or implementation. The two engine labs remain intact.
[Likely] Keep generated imports, caches, exported builds, test reports and secrets out of Git. Use Git LFS selectively for approved large binary assets. Verify asset rights before uploading. Test restoration from a clean checkout including LFS files. A remote only protects work pushed to it.
[Certain] Repository root, backup policy and merge enforcement details remain open.

## Repository and asset management
[Certain] Owner selected B, hybrid with Git LFS. Keep code, project configuration, game data, tests and tools in Git. Use Git LFS in the same private GitHub repository for large game-ready binaries. Keep editable Blender originals, source textures and generation experiments in separate storage with independent backup. Build artifacts stay local.
[Likely] Classify files by their role before choosing LFS patterns. If the game imports an original directly, the checkout must include that dependency or use an exported equivalent. Verify that a clean checkout with LFS and the documented toolchain builds and launches without access to the art archive. Preserve both labs outside production.

## Existing storage workflow
[Certain] Owner describes the Godot and Unity workflow as a working copy under C:\sourcecode, an additional shared copy on the same PC closed to agents, and GitHub off the PC using Git LFS. Respect the agent access boundary. The Unreal workflow uses project-local .lore and backup on E: without GitHub. No change to either workflow requested.
[Certain] The table does not specify whether the separately stored editable originals are included in an off-PC backup. GitHub coverage of the production repository alone would exclude files kept outside it.

## Art handoff | 29 December 2026 | Intended game

[Certain] Sources are the [handoff](ART-TO-TECH-2026-12-29.md) and [visual record](VISUAL-DECISIONS-v0.1.md) §§1.1–2.8 and 3.1–3.2. Later approvals supersede earlier proposals. These decisions assign no delivery milestone and add nothing to Iteration 01. Shared v0.4 drafts await consolidation.

### Confirmed owner decisions

| Source | Rule |
| --- | --- |
| 1.1–1.2 | [Certain] Give each airport distinctive surroundings, retaining useful local features with freedom to adapt geography. Occasional local stories require no input and have zero operational effect. Scheduled events can drive flight demand. The football final and charter wave are a draft example. |
| 1.3–1.5 | [Certain] Growth increases local activity and produces lasting nearby development. Require BOTH a relevant completed upgrade and sustained passenger demand. A single event spike cannot qualify. Airport decisions influence project type indirectly. The city chooses and manages projects automatically. |
| 1.6 | [Certain] Show empty plot → active construction → unfinished structure → completed building. Animate construction activity. |
| 2.1, 3.1–3.2 | [Certain] Fictional manufacturers and airlines, original aircraft with realistic characteristics. Each manufacturer has a distinctive design language. Real families are broad references only. Exclude replicas, real logos and copied liveries. First aircraft option B starts from original concept art in the visual session. No asset approved. |
| 2.2–2.3 | [Certain] Badge design B. Show only the assigned runway number on arrivals until touchdown, then remove it. From terminal departure show the assigned number and takeoff icon. Timing C starts the departure fade at liftoff. Neither change establishes runway clearance. |
| 2.4–2.6 | [Certain] Players judge routine occupancy from aircraft positions, without an occupancy overlay. Keep closures distinct. Safe shared use alone produces no warning or penalty. Only after clearance, evaluate actual trajectories. Highlight both aircraft only for a predicted collision within range. Suppress distant conflicts. Vary range with closing speed between configurable minimum and maximum distances. No preview, order blocking or automatic intervention by the warning system. |
| 2.7–2.8 | [Certain] Easy warns early, Normal at standard timing, Hard late while correction is still possible. Expert disables all predictive collision cues. Keep intentions, mayday and closure alerts and identical physical collision rules across presets. No separate sensitivity slider. No other difficulty changes implied. |

### Timing experiment | No results yet

[Certain] Measure the reaction window as **last effective command issue time minus first warning onset**. The command must still be able to avert contact after execution delay and maneuver time. Time until impact alone overstates the available response when a maneuver needs time.

| Preset | Approved for trial only |
| --- | --- |
| Easy | [Certain] 8 seconds |
| Normal | [Certain] 5 seconds |
| Hard | [Certain] 2 seconds |
| Expert | [Certain] Off. No onset or reaction window. |

[Guessing] Earlier 30 m minimum and 200 m maximum are suggestions only. The earlier single 5 s idea gives way to preset trials. A 1–2 s fade, red outline plus triangle and fallback badge design C (distinct colors and direction icons for both movements) are unapproved test ideas. Compare C only if B causes repeated confusion.

[Certain] A necessary condition for meeting a target is that both clearance and range entry occur by the last effective issue time minus the target. Prediction must also be positive by then. For example, if the last effective command is at 12 s, Normal needs a warning by 7 s. Range entry at 9 s leaves at most 3 s. Clearance at 13 s already leaves no effective response. Neither case authorizes a preview, a larger cap or a timing guarantee.

### Technical recommendations | Future work

- [Likely] Keep operational events, demand history, movement, runway occupancy, closure, prediction, physical incidents and persistent development in the simulation. Define operational geometry and tuning in JSON. Map stable airport, plot, aircraft type and airline IDs to Godot presentation resources. Use separate randomness for scenery so changing story frequency cannot alter traffic.
- [Likely] Publish scheduled event start/end, demand samples with source, upgrade completion, project selection and stage changes. A schedule can drive both charter generation and visible traffic. Decorative queues never feed back into operations. Keep city projects separate from the player's airport works queue. Scale animation independently of progress.
- [Likely] Publish assignment changes, terminal departure, accepted clearance, touchdown, liftoff, runway entry/exit and closure/reopening separately. Derive occupancy from physical use of the runway. Drive badges from assignment and phase. Publish predicted pair start/end, assistance onset/clear and actual contact separately. Reevaluate on trajectory changes. Keep incident detection running on Expert.
- [Likely] Predict with the same movement, swept contact and height rules used for resolution. Use simulation distances and relative closing speed, independent of camera scale and compressed art. Evaluate the configured range and assistance preset separately from physical contact. Check crossing and turning routes where current closing speed alone can mislead.
- [Likely] Extend the existing versioned snapshot with active schedule IDs and progress, demand history sufficient to resume the measurement window, completed upgrades, plot/project IDs, stage and progress, aircraft identity, assignments, phases and transition times, accepted orders, motion, closures, preset, active warning pairs and incident state. Restore or deterministically derive occupancy and predictions. Rebuild visuals without replaying one-time effects or resetting timers.

### Proposed verification | After authorization

1. [Likely] Replay identical safe shared use, slow taxi, fast opposing, altitude-separated and late-clearance encounters on all four presets. Log pair IDs, clearance, first predicted contact, range entry, first eligible simulation tick, first displayed warning, last effective command issue and actual impact if any. Record missing events explicitly. Compare physical outcomes with identical inputs.
2. [Likely] Branch the same replay at successive ticks for each legal correction on either aircraft. Find the latest issue tick that actually averts the incident through safe separation. Compare with the uncorrected run. Distinguish already unavoidable at clearance, avoidable with a short window, warning after the deadline, missed warning and target met. Record which condition delayed onset. Expert suppression is expected.
3. [Likely] Require both aircraft identified for eligible conflicts, no alert on safe sharing or distant traffic, and no predictive visual or audio leaks on Expert. Check intentions, mayday and closures throughout. Test shared assignments, touchdown while still occupying, liftoff fade and reassignment at 1x and 2x in day, night and rain, including red liveries. Compare high and reduced quality for identical simulation events and check display delay separately.
4. [Likely] Test upgrade alone, sustained demand alone, upgrade plus isolated surge and both qualifying conditions together. Only the last may start development. Resume mid-event and mid-construction and compare with uninterrupted runs for single delivery of flights, stage transitions and lasting completion. Disable decorative activity and compare flight outcomes. Profile event peaks and construction motion.

### Conflicts and unresolved dependencies | For consolidation

- [Certain] D06 warning authority is now advisory. The [PRD](world-of-runways-prd-v0.4.md) lines 105–108 and 169 and [GDD](world-of-runways-gdd-v0.4.md) lines 63, 99 and 310–323 need qualification. Pre-release conflict location, universal actionable forecasts, projected overlap, countdowns, audio and incident reviews assuming a prior warning conflict with one or more approved cases. Keep ordinary intentions and operational forecasts available. An emergency closure remains a separate operational restriction.
- [Certain] PRD line 73 proposes earlier radar warnings. GDD line 63 proposes untouched automatic approaches. What radar improves on Expert and what constitutes clearance for automatic traffic remain unresolved. [Likely] Consider earlier arrival information for radar without exposing predicted collisions. Define eligibility for mixed automatic and manually cleared pairs before testing.
- [Certain] D06 consequences and retries, separation geometry, commitment, go-around limits, diversion and D17 closure exceptions remain open. [Likely] Define legal interventions, command latency, maneuver performance and height transitions before claiming a last effective action. Resolve distance reference, bounds, tuning ownership, prediction horizon, map scale and real versus simulation seconds during speed changes. Log both clocks. No policy yet for impossible targets.
- [Certain] Passenger metric, threshold, observation window, freight eligibility, example buildings, story frequency, delivery milestones, animation budgets, first aircraft class and dimensions, aircraft names and commercial rights review remain open. HUD review owns warning appearance, fade duration and fallback styling. [Likely] Define how to distinguish event demand from sustained growth before choosing a rolling average. A large one-off spike could otherwise satisfy it.

## Iteration 01 PRD | Earlier draft parked pending goal review | 29 December 2026

[Certain] The owner approved small learning iterations and operates Godot. This proposal needs explicit sign-off. The limited exception would defer the wider v0.4 before-prototype decisions for this isolated exercise only. It does not approve the traffic prototype, first playable or production PRD.

**Problem**  
[Likely] Establish that the player can direct one aircraft in Cairo and understand the result, while learning where input, movement and display belong.

**Success criteria**
- [Likely] One stationary aircraft is visible. A destination input before selection leaves it stationary. Selecting it gives visible feedback.
- [Likely] One valid destination command shows the target. The aircraft moves toward it, stops there without overshooting and stays there until another command. Repeat with a second destination after stopping.
- [Likely] Given the same start, target and elapsed movement time, an independent movement check and the displayed result agree within a documented tolerance. Movement works without camera or input logic.

**Scope and constraints**  
[Likely] One simplified Cairo view, one temporary aircraft marker, selection and one point destination at a time. Use a straight line and constant speed for the exercise. Exclude route drawing, taxi networks, clearances, traffic, badges, collision systems, difficulty, city life, saves, economy and new art. First-playable save commitments stand.

[Certain] Godot and GDScript, owner-operated editor, one guided step at a time. Keep movement rules separate from input and rendering. Preserve both labs. Verify the active working copy and instructions before setup. No repository setup or asset generation authorized.

**Plan after sign-off**  
[Likely] Verify the workspace, establish the Cairo view and marker, add selection, pass a destination to independent movement logic, then compare the movement check with two observed trips. Wait for each owner result and record lessons.

**Earlier question | Superseded below**  
[Likely] First decide whether a straight-line point command is sufficient for the learning exercise. It isolates movement but cannot validate taxi routing. Then settle the test surface and arrival tolerance and request explicit PRD sign-off. No implementation before approval.


## Ground movement end goal | Initial proposal

[Certain] Owner confirmed taxiway-based movement as the target. Basic movement, realistic handling and route following are complementary building blocks. Establish the intended player experience first, then break it into iterations. Neither the earlier free-point exercise nor the subsequent one-turn proposal has approval. No implementation before PRD sign-off.

[Likely] Working target from GDD v0.4 lines 71–78 and PRD v0.4 line 111. After landing, the aircraft follows a predefined route to an available gate or waits if capacity is full. After service, the player selects the ready aircraft and departure runway end. The aircraft follows taxiways, turns, adjusts speed and stops short of the runway pending takeoff clearance. The simulation handles steering. A straight segment is part of a route, not permission to cross arbitrary terrain.

Open question for owner review — Does the player assign the departure runway end and leave the taxi route to the aircraft, or also direct it through individual taxiway junctions?
## Aircraft controls | Owner clarification

[Certain] The player assigns departure runways and may override inbound assignments. Aircraft calculate routes and steer automatically. The player intervenes at specific decision points. Review the end goal before planning iterations. No change to PRD approval or implementation status.

| Phase | Owner direction |
| --- | --- |
| Inbound | [Certain] Each inbound aircraft enters play already approaching its assigned runway. Without player input it continues normally to land. The aircraft calculates its course, chooses a terminal and determines its taxi route. Before landing commitment the player can speed it up, slow it down or reassign the runway. |
| Temporary deviation | [Certain] Drag the inbound aircraft away in a chosen direction. It loops away, recalculates and rejoins automatically. Preserve the runway assignment. This is a player maneuver, with no automatic collision avoidance implied. |
| Ground | [Certain] Taxi automatically to the chosen terminal after landing or toward the assigned departure runway from the terminal. Aircraft on the same route queue first in, first out. In either direction, stop before a controlled crossing until the player selects the aircraft and clears it to cross. The crossing is where a taxiway intersects an active runway. |
| Departure queue | [Certain] Stop at the front. Line Up moves to the runway start and waits. Takeoff from the queue moves to the start and proceeds into the takeoff roll without another command. |

### Reconciliation and open questions

- [Certain] GDD v0.4 lines 63–78 propose automatic runway selection for untouched arrivals, drag-to-circle until another order and limits before commitment. The owner's temporary loop and automatic return replace that drag proposal. Keep runway assignment separate from temporary guidance. The owner confirmed preassigned arrivals on 30 December. The initial selection algorithm remains open. Speed controls and Line Up belong to the intended game. Their delivery order remains undecided.
- [Certain] The response to a runway change issued just before commitment remains open. [Likely] If a new approach is infeasible directly, attempt a go-around and rejoin. Define what happens if touchdown occurs first. Test late speed, drag and reassignment commands against actual maneuver limits before measuring warning windows.
- [Certain] FIFO covers shared routes and merges. Opposing traffic remains open. The owner rejected the earlier proposal to reserve exit space before crossing. Keep traffic flow rules distinct from predictive assistance. A player clearance is permission, never a guarantee of safe separation. Preserve closure restrictions on every difficulty.
- [Likely] Track ordered queues, active crossing permissions, terminal stand reservations, temporary deviations and departure phases in simulation and saves. Define how an occupied stand affects routing and whether a lined-up aircraft may vacate. A lined-up departure occupies the runway even while stationary. Reevaluate predictions on movement orders without previewing them.

### Runway crossing | 30 December 2026

[Certain] Both inbound and outbound taxi traffic stop before crossing an active runway and wait for explicit player clearance even when empty. On an open runway the aircraft proceeds when cleared. The player owns timing. Occupancy or a predicted collision cannot delay or veto the command. Existing post-clearance assistance rules apply by difficulty. A closed runway remains unavailable.

[Certain] A full exit taxiway does not delay crossing. Once cleared, the aircraft enters and can stop on the runway behind the queue. The player risks a collision with an inbound aircraft. Occupancy alone neither closes the runway nor triggers an incident.

[Certain] Each crossing order applies only to the selected aircraft at that crossing. The next aircraft advances in FIFO order to the holding point and stops until it receives its own clearance. No following aircraft inherits permission.

[Likely] Test a blocked crossing with an approaching arrival. Verify that the stopped aircraft remains in collision checks and resumes automatic taxi when space opens.

### Taxiway merges | 30 December 2026

[Certain] Automatic FIFO at merges. The first aircraft to reach the junction goes first, regardless of arrival or departure status. No player order is required for the merge itself. Runway crossing clearances still apply.

[Likely] Break simultaneous arrivals consistently using a stable aircraft ID. Open question - How should opposing traffic share a narrow two-way taxiway where aircraft cannot pass?

### Opposing taxi traffic | Deferred to an engine trial | 30 December 2026

[Certain] Owner deferred whether automatic taxi routing should hold a departure to protect an arrival's runway exit. No priority rule or taxiway layout approved. Preserve FIFO at merges and individual player crossing orders even with a blocked exit. This trial has no assigned iteration. No implementation before PRD sign-off.

[Likely] In Godot, replay identical opposing traffic with and without holding the departure before the shared section. Show where each aircraft can physically wait and whether the arrival's tail clears the runway. Compare runway occupancy time, departure delay and deadlocks. Check whether a proposed rule would override FIFO at a merge and flag any conflict for owner review.

### Inbound default | 30 December 2026

[Certain] The runway number is visible from arrival. No player confirmation or initial holding pattern is required. The player may leave the approach alone or override the assignment before landing commitment. This clarification does not settle emergency closure behavior or the last physically effective maneuver.

[Certain] The player manages inbound spacing, including two arrivals assigned to the same runway. Aircraft continue their approaches without automatically slowing, holding or rerouting to separate themselves. The player can adjust speed, drag an aircraft away temporarily or reassign its runway. Close spacing alone is not a collision. Predictive warnings remain advisory.

[Likely] Treat an active assigned approach as cleared for collision warning eligibility, including when the player gives no order. This would allow warnings between two untouched approaches subject to actual predicted contact, range and difficulty. Owner decision pending.

### Action commitment | 30 December 2026

[Certain] Owner wants a point of no return for aircraft actions. A departure already taking off cannot be reassigned to another runway. Takeoff abort rules remain open. The dynamic inbound commitment decision below supersedes the earlier permission to reassign until touchdown.

[Likely] Define commitment per command and flight phase. The earlier proposal to display command lock timing is withdrawn for inbound landing commitment. Distinguish when an order is allowed from when it can still prevent contact. A departure may be committed while an inbound aircraft can still maneuver.

[Certain] Departure runway reassignment locks when the aircraft finishes aligning at the start of its assigned runway. This applies to both Line Up and direct Takeoff, even before acceleration. Line Up still waits for a separate Takeoff order.

[Certain] Owner permits Vacate Runway while lined up and waiting if physically possible. See the controls checkpoint after the fleet review.

## Fleet and ground servicing | 30 December 2026 | Future gameplay review

[Certain] Read the [aircraft brief](AIRCRAFT-ASSETS-v0.1.md), [visual decisions](VISUAL-DECISIONS-v0.1.md) §§4.1–4.2 and [inventory](ASSET-INVENTORY-v0.2.md) AIR and ownership entries. Compare [GDD v0.4](world-of-runways-gdd-v0.4.md) lines 72, 101–114 and 124–129 and [PRD v0.4](world-of-runways-prd-v0.4.md) line 120. This review assigns no work to Iteration 01. Shared drafts remain unchanged. No asset production or implementation authorized.

### Confirmed direction

- [Certain] Six fictional manufacturers and 22–26 planned models. Aircraft of different sizes should differ in speed and gate time. The owner wants a medium narrow-body and a heavy four-engine jet to play differently. Real families are broad references. No manufacturer bonuses or exact performance figures approved.
- [Certain] Hybrid ground servicing. Availability of services, staffing and upgrades affect turnaround. Vehicle animations depict the underlying work. Completion does not depend on a vehicle driving to the aircraft or finishing a clip.
- [Certain] AC01–AC24 are a proposal, including 14 base designs, seven edits and three shared-geometry configurations. Neither 24 separate movement profiles nor individual overrides have been approved. Art phase codes do not allocate technical iterations.

### Recommendation for later owner review

[Likely] Use a category default for motion and footprint assumptions, a separate passenger or freight configuration for capacity and work, and sparse model overrides for demonstrated differences. A flat category table alone hides differences within a category. Maintaining 24 independent tables duplicates tuning and increases regression work. Do not inherit performance from the mesh, parent art ID, livery, special-flight badge or manufacturer.

[Likely] In versioned operational JSON, resolve a model ID to one movement category and one service configuration. Apply explicit model fields over the corresponding defaults once. Keep actual payload, fuel remaining, orders and service progress on the flight. Apply temporary weather, speed orders and airport effects to that flight without changing the defaults. Validate units, missing references, unknown fields, incompatible capacity units and impossible ranges. Keep a readable record of effective values and their sources for tuning and replays.

**Candidate grouping for comparison only**

| Motion family | Proposed IDs | Review concern |
| --- | --- | --- |
| Light propeller | AC04 | [Likely] Trainer may need minimal service. |
| Small commuter twin | AC21, AC23 | [Likely] Same proposed geometry, passenger versus freight work. |
| Regional turboprop | AC02, AC16 | [Likely] Check longer variant against stand and turn geometry. |
| Executive jet | AC03, AC07, AC18 | [Likely] Check whether the largest variant warrants different braking or service needs. |
| Regional jet | AC05, AC13, AC17 | [Likely] Compare high-capacity variant at the same stand. |
| Narrow-body twinjet | AC01, AC06, AC08, AC10, AC11, AC19 | [Likely] AC10 shares AC01 geometry but needs freight work. Recheck stretched variants. |
| Wide-body twinjet | AC09, AC15, AC20 | [Likely] AC15 shares AC09 geometry with cargo handling. |
| Heavy transport | AC12, AC14, AC22, AC24 | [Likely] Test whether super-heavy and oversize types need separate defaults. AC24 nose loading affects service clearance. |

[Likely] The draft's six gameplay labels can remain useful for display or scenario design. A single Cargo movement profile would make AC23 and AC24 behave alike despite very different footprints. An edited mesh requires new measurements, never an automatic speed or capacity change. Use a selected-flight cue for operational differences that are hard to see from above.

### What the simulation should calculate | Recommended, untested

| Input or outcome | Proposed treatment and player consequence |
| --- | --- |
| Approach speed | [Likely] Define nominal and allowed speeds in m/s with a response rate. Speed orders take time. Recalculate arrival estimates, spacing and feasible intervention windows. |
| Acceleration and braking | [Likely] Separate takeoff acceleration, taxi acceleration and landing/taxi deceleration in m/s². Combine with rotation and touchdown speeds, surface conditions and exit positions to predict roll distance and stopping. Never snap to a missed exit. |
| Taxi speed and turning radius | [Likely] Use a straight taxi limit in m/s and minimum ground radius in m at a defined reference point. Slow for bends. Check the swept wing and tail envelope at turns, stands and available vacate exits. Use separate airborne turn limits for drag and rejoin. |
| Climb rate | [Likely] Use vertical m/s after liftoff or go-around. Keep checking height and swept contact after badge fade. A climb command does not instantly remove a conflict. |
| Runway occupancy | [Likely] Derive from actual footprint, movement and runway boundaries, including line-up waits, crossings, missed exits and blocked tails. Track actual entry and clearance separately from approach forecasts. Define airborne clearance geometry before tuning. Never release by timer. |
| Capacity and turnaround | [Likely] Store seats or freight mass capacity in kg separately from actual load. Work depends on configuration and load, with fixed setup work where appropriate. A full flight and an empty one can differ. Keep freight separate from passenger development metrics pending owner review. |
| Fuel usage | [Likely] Separate starting usable fuel from burn rate. Choose a consistent fuel unit and cost per active simulation second for approach, deviation and go-around. Estimate remaining endurance from current burn. Recompute diversion reach after changes. Inbound fuel stops affecting play at successful touchdown. Outbound aircraft have no fuel mechanic. |

[Guessing] Trial hypothesis only. Give AC01 a tighter turn, shorter runway use and lighter gate workload than AC12 under comparable conditions. Test a departure gap that fits AC01 but requires holding AC12, then compare which exit each landing can reach. Avoid assuming every heavy aircraft is slower in every phase. No real-world specifications, multipliers or timings adopted.

### Hybrid turnaround | Recommended, untested

[Likely] At stand arrival determine required work from the configuration and load. Examples include passenger exchange, baggage, freight loading and servicing. Represent each required service as available capacity and remaining work. Allocate finite staff or service slots across stands once. Upgrades may increase slots or processing rate. Parallel independent work can overlap. Dependent work waits for prerequisites. A flight becomes ready when all required work finishes. Keep manual staffing controls, task list and concurrency policy open.

[Likely] The GDD's one turnaround timer can display the current estimate. It cannot independently declare completion while mandatory work is blocked. Show the bottleneck and revise the estimate when resources change. Distinguish unavailable service from a busy crew. Decide how to prevent an unsupported aircraft from permanently trapping a gate. Keep service staff separate from construction crews unless explicitly linked.

[Likely] Publish service waiting, started, paused, resumed, completed and aircraft-ready events. Animate vehicles from those states. Graphics quality, missing clips and offscreen culling must never alter readiness. Save profile revision, actual load, fuel, motion, queues, service allocations, remaining work and upgrade state. Restore without duplicating completion or rewards.

### Proposed minimum handoff before production

[Likely] Each art agent supplies stable IDs, revision, dependencies and a measured reference export with units, forward/up axes, ground datum and local anchor transforms. Use metres and a 1 m reference. Confirm axis conversion in a GLB round trip. Mark estimates separately from measured values.

| Owner | Deliverable for technical review |
| --- | --- |
| AIR | [Likely] AC ID, geometry ID and variant relationship, length, wingspan, height, overhead outline, nose/main wheel contacts, ground reference, nose/tail overhangs, passenger and cargo door locations and heights, tow hitch and named service sockets with facing, moving pivots and clearance envelopes. Recheck edits and list socket differences for shared meshes. |
| VEH | [Likely] Equipment IDs and supported service types, footprints, hitch or docking transforms, working reach, approach and clearance space, clip names and animation phases. Durations guide visuals only. |
| BLD | [Likely] Stand footprints and stop references, bridge pivot, reach and height limits, fixed obstacles, equipment access and service connection locations. |
| MAP | [Likely] Scaled layout reference with taxi centerlines, bends, usable widths, runway edges, exits, hold points, stand positions, service lanes and ground heights. Flag compressed dimensions. |
| Technical / GOD | [Likely] Validate measurements against authoritative JSON geometry and approved simulation scale. Own motion, collision shapes, route feasibility, fuel, capacities, service rules, estimates, saves and balancing. Art supplies fit evidence. No performance values inferred from pixels or animation length. |

### Conflicts, open decisions and future checks

- [Certain] GDD v0.4 proposes any open runway for any aircraft, fixed trial timings and fuel consumption ending at touchdown. [Likely] Treat existing times as comparison targets. Check whether all proposed aircraft can physically use each compressed layout. Flag impossible turns, roll distances or stand fits for owner review before introducing restrictions. Decide the time scale before setting inbound burn rates.
- [Likely] Compare AC01 and AC12 on the same Cairo route and weather. Record order time, alignment, liftoff, touchdown, tail clearance, last effective correction, fuel spent and gate-ready time. Use the same motion rules for prediction and actual movement. Keep difficulty effects limited to assistance. Verify a blocked exit still permits the player-ordered crossing.
- [Likely] Compare AC01 and AC10 with identical movement defaults to isolate service differences. Change one model field and verify siblings remain unchanged. Test two stands competing for one crew, a service outage, an upgrade mid-job, suspend/resume and visuals disabled. Require consistent completion order, no duplicate allocations and identical outcomes with or without animation.
- [Likely] First art fit review after authorization can pair AC01, GS01 tug, TM02 gate bay, AF03 stand and CT01 layout. Check wheel contact, hitch, bridge and service access at 1x and 2x. Repeat with a heavy aircraft and a shared cargo variant before generalizing.
- [Certain] Park fleet tuning for later discussion. Open choices include category boundaries, override policy, capacity effects, inbound fuel rates, staffing control, service failure handling and runway compatibility. No values tested.

### Resume aircraft controls

[Certain] A lined-up aircraft waiting before takeoff may be ordered to vacate if physically possible. Alignment still locks direct runway reassignment. Vacating takes actual movement and does not guarantee timely clearance.

[Likely] Check reachable exits against aircraft turning limits and available space. Keep the aircraft occupying the runway until clear.

[Certain] Vacating keeps the departure runway assignment locked. The aircraft physically exits, taxis back to the same runway and joins the back of its departure queue on return. It loses its previous place. Time passes and patience continues to drain throughout the maneuver and wait, even if the queue was empty. No separate financial penalty.

[Certain] Emergency closure exception after vacating - If the assigned runway closes for an emergency while the aircraft taxis back, the player may reassign it to another open runway. The aircraft joins the back of the new departure queue. Elapsed time and lost patience are retained. This decision does not cover aircraft still on the runway.

### Inbound landing commitment | 30 December 2026

[Certain] Calculate each inbound aircraft’s commitment point dynamically from current altitude, speed and maneuvering capabilities. Until commitment, the player can change the runway, drag the aircraft away or adjust its speed. At commitment all three controls lock, even if still airborne. The aircraft automatically manages final landing speed and lands on the assigned runway. Different models can reach commitment at different points.

[Likely] Use the same movement rules for control availability and warning tests. Check both sides of the cutoff at different speeds and across models. A particular collision may become unavoidable earlier, or another aircraft may still be able to avoid it. The exact calculation and tuning remain untested.

[Certain] No landing commitment display, even on selection. No countdown, padlock or other indicator of approaching or reaching the cutoff. The three controls still lock. Runway assignment badges and difficulty-based collision warnings retain their separate rules.

### Inbound speed commands | 30 December 2026

[Certain] Before landing commitment, offer three commands. Slow reduces approach speed, Normal restores standard approach speed and Fast increases approach speed. No continuous slider. At commitment, automatic landing speed control takes over.

[Likely] Approach aircraft-specific target speeds gradually within each model’s limits. Exact speeds and response rates remain open.

[Certain] A temporary drag deviation preserves the selected speed command through the loop and return to approach. It remains in effect unless the player changes it or automatic landing speed control takes over at commitment.

[Certain] Before landing commitment, fuel is the only limit on repeated drag diversions. Each loop consumes fuel. No fixed loop count.

[Certain] Inbound fuel burn per second depends on speed and aircraft model. For the same aircraft under comparable conditions, Slow burns less per second than Normal and Fast burns more. Exact rates remain open.

[Likely] Compare elapsed time and total fuel used over the same approach at all three speeds. A lower rate can be offset by a longer approach. Recalculate estimated endurance when burn changes.

### Fuel emergency sequence | 30 December 2026

[Certain] Low fuel triggers a visual warning. Critical fuel triggers a mayday declaration. Before landing commitment, at fuel exhaustion the aircraft attempts a forced landing on the nearest reachable open runway regardless of original assignment. If none is reachable, the aircraft is lost. The player remains responsible for clearing conflicting traffic. Occupancy alone does not close a runway.

[Likely] Evaluate physical reachability before ranking runways by distance. Warning thresholds, reachability calculation and consequences of aircraft loss remain open. Emergency closure during a committed approach remains a separate issue.

[Certain] After landing commitment, fuel exhaustion cannot change the runway or restore player controls. Continue the assigned landing attempt. There is no guarantee of success. Normal physical collision rules apply.

[Certain] Successful touchdown ends the inbound fuel constraint. Even at zero fuel the aircraft can roll out, exit the runway and taxi to its terminal under normal queue, crossing and collision rules. Fuel alone cannot strand it or trigger a new emergency on the ground.

[Likely] Test zero fuel just before, exactly at and just after successful touchdown. Process successful touchdown before any same-tick inbound fuel alert. Compare ground movement with a fueled arrival under identical traffic and commands.
[Certain] Fuel is an inbound-only mechanic. Outbound aircraft use patience as their time pressure. No outbound fuel tracking, consumption, warnings or exhaustion during ground operations, takeoff or climb. A departing aircraft never inherits inbound fuel constraints from its previous flight.

### Outbound patience | 30 December 2026

[Certain] Patience starts as soon as servicing finishes and the aircraft is ready at the terminal, even before runway assignment. It drains while waiting at the gate, taxiing, queueing, crossing, lining up and rolling for takeoff until liftoff. Vacating or changing the assigned runway does not reset it.

[Certain] D10.11 resolves the consequence of zero outbound patience.

### D10 | Scoring discussion | Three performance indicators confirmed

[Certain] Owner requested a review of the purpose of cash, efficiency, satisfaction and score before choosing the zero-patience consequence. GDD v0.4 lines 238–244 preserve the earlier three-way split. PRD v0.4 line 205 leaves economics and failure open. The decision below supersedes the earlier score proposal. Payout and failure rules remain open.

[Likely] Test cash for investment, operational metrics for diagnosis and explicit appointment objectives for career evaluation. Track service reliability over time only if it changes a decision such as airline offers. Treat safety as a separate condition. Raw fuel remaining is affected by initial reserves and aircraft type. Patience alone misses delays before terminal readiness. Include overdue unfinished flights so delaying dispatch cannot hide poor performance.

[Certain] Owner leans toward efficiency and satisfaction as the two sources of pride at day end. The owner subsequently confirmed the system below.

[Likely] Measure efficiency through operational results such as throughput and waiting time for comparable traffic. Measure satisfaction through service experienced by people or airlines, including severe delays hidden by averages.
[Certain] Show three independent performance indicators alongside available funds. Track operational efficiency, passenger satisfaction and airline satisfaction separately. Money is a spendable resource. Formulas, weighting and consequences remain open.

[Likely] Track each group separately so the daily report can explain diverging results. Passenger counts and airline service commitments can give the same disruption different effects.

[Certain] Owner decision, 30 December 2026. Remove traditional numerical scoring from Career and Endless. No standalone points, score bonuses or score penalties in either mode. Career progression uses appointment objectives, with exact requirements open. Numerical scoring is reserved for possible future challenges or competitive leaderboards. Neither feature is authorized.

[Certain] At consolidation reconcile GDD v0.4 skill points, incident point deductions and best-score payout assumptions. No automatic conversion to cash or satisfaction penalties. Keep shared PRD and GDD unchanged until consolidation. No implementation or Iteration 01 expansion. Agree the end goal before planning iterations and obtain PRD sign-off before building.

### D10.1 | Operational efficiency

[Certain] Owner selected C. Compare each shift with what was realistically achievable given traffic demand, airport capacity and operating conditions. The quiet and busy shift examples illustrate the decision. Neither shift automatically ranks higher. The formula remains open.

[Likely] Test identical traffic with one runway closed for weather versus planned construction. Adjusting for both could hide the cost of poor scheduling. Decide how to treat player-controlled capacity reductions before choosing a formula.

### D10.2 | Player-controlled disruptions

[Certain] Owner selected B. Adjust the operational efficiency benchmark for external disruptions only. A storm closure lowers the benchmark. A closure for player-scheduled construction does not. The player remains accountable for construction timing. This decision applies to operational efficiency alone.

[Likely] Compare identical shifts with the same runway closed for the same duration. Verify that only the weather case receives an adjustment. Leave the size of the adjustment open until the formula is agreed.

### D10.3 | Passenger delay

[Certain] Owner selected A. Count the full delay passengers experience, including weather disruption. In the example, all 60 in-game minutes count. The satisfaction formula remains open.

### D39 | Time compression discussion

[Certain] GDD v0.4 line 179 proposes 40 real seconds per simulated hour. PRD v0.4 line 95 uses 15 seconds for an abbreviated test. Neither pace is approved.

[Likely] Start by testing the 16-minute day. Check that a player can respond to conflicts and that normal taxi and service time do not count as delay. Decide the normal-speed target before tuning fuel, patience or satisfaction.

### D39.1 | Operating day duration

[Certain] Owner selected B. Target 16 to 20 minutes of active play per 24-hour operating day at normal speed, excluding pauses and between-day management. With uniform time compression this gives 40 to 50 real seconds per game hour (90:1 to 72:1). Exact pace, shift structure and movement timing remain open.

[Likely] Timing test proposal. Compare both endpoints using the same Cairo flight schedule, weather and aircraft movement settings. Observe missed conflicts and stretches with no decisions. No test authorized or run.

### D39.2 | Time controls

[Certain] Owner selected B. Offer pause, 1x, 2x and 4x. Commands while paused remain open. Owner raised whether one simulated hour leaves enough time before a penalty. No one-hour penalty or patience limit was agreed.

[Likely] For passenger satisfaction, measure lateness against an expected departure that allows normal taxi and takeoff. Count all late minutes including weather. Test a gradual loss against a busy Cairo queue, checking how much time remains to act after a warning at each speed. Keep outbound patience distinct.

### D10.4 | Passenger delay tolerance

[Certain] Owner selected C. Delay tolerance varies with passenger type, flight type and airport amenities. Continue measuring the full delay including weather under D10.3. Passenger categories, facilities, exact grace periods and satisfaction loss rates remain open.

[Likely] Apply terminal amenities only to time spent in the terminal. Preserve any benefit already earned when passengers board. Compare equal delays at the gate and on the taxiway before tuning values. The boarding boundary remains open.

### D10.5 | Passenger comfort after boarding

[Certain] Owner selected C. Terminal amenities benefit passengers only while in the terminal. Preserve benefits already earned. For the same additional delay, dissatisfaction grows faster after boarding, including while still at the gate. The rate and treatment of boarding in progress remain open.

[Likely] D10.6 proposal. Board automatically unless the player holds boarding. A hold occupies the gate. If boarding counts as required servicing, a hold could postpone the start of outbound patience. Resolve that interaction before adopting manual holds.

### D10.6 | Automatic turnaround

[Certain] Owner selected A. Arrival at the terminal stand triggers automatic servicing and boarding for passenger flights. The player neither starts nor holds boarding. This supersedes the proposed boarding hold. Outbound patience still starts when the aircraft is ready for departure. Existing departure controls remain unchanged.

[Likely] D10.7 proposal. Measure passenger delay against scheduled takeoff, including delays caused by slow servicing before the aircraft becomes ready. Preserve the separate outbound patience clock.

### D10.7 | Management and recovery

[Certain] Owner adopted a game-wide principle for the 75% traffic control and 25% management direction. Good management makes traffic control easier. Poor management increases operational difficulty while leaving room for skilled play to recover.

[Certain] Record the full delay from scheduled takeoff. Normal servicing carries no penalty. Give late minutes attributable to excessive servicing less weight in passenger dissatisfaction than late minutes spent waiting after readiness. Keep outbound patience tied to readiness.

[Likely] Test 50% weight for late servicing. The rate is provisional. Check the case where boarding finishes before servicing so the post-boarding rule and the servicing adjustment do not count the same minute twice.

### D10.8 | Airline satisfaction

[Certain] Owner selected C with B as fallback. Evaluate each airline over several operating days using rolling performance. Daily performance is the fallback. The handling of serious incidents remains open.

[Certain] Owner confirmed both uses of daily performance. In play, evaluate each airline daily until it has sufficient operating history, then switch to rolling performance. During design, retain daily evaluation as a simpler replacement if playtesting shows the rolling model is unnecessarily complicated. The minimum history is still open.

### D10.9 | Airline satisfaction window

[Certain] Owner chose a rolling three-day window so players see results sooner.

[Likely] Update at the end of each day. Use the current day and previous two calendar days. Count only days with flights for that airline. Use daily evaluation with one active day and rolling evaluation with two or three. If no flights occurred in the window, show no recent activity. These rules remain open.

### D10.10 | Active days and mixed operations

[Certain] Owner approved one satisfaction rating per airline across all flight types. Use the last three days on which that airline operated. Days without flights do not displace earlier results. This supersedes the D10.9 calendar proposal. Flight type determines scheduling patterns and service expectations. Exact frequencies, weighting and the threshold for leaving daily evaluation remain open.

[Likely] Check a mixed airline with passenger and cargo flights on the same day. Both contribute to one rating and the day counts once. Check an intermittent cargo airline operating Monday, Wednesday and Friday. All three days contribute on Friday.

### D10.11 | Zero outbound patience

[Certain] Owner selected A. When outbound patience reaches zero before liftoff, the aircraft continues under normal ATC rules. Only airline satisfaction incurs a penalty for reaching zero. Flight payment is unchanged. Existing passenger delay rules still apply independently.

[Likely] Apply the penalty once per departure to avoid repeated deductions while waiting for safe clearance. Magnitude and frequency remain open.

### D10.12 | Flight revenue

[Certain] Owner selected B. Pay separately for each completed milestone of landing, servicing and departure. Payment amounts and precise completion triggers remain open.

### D10.13 | Commercial revenue

[Certain] Owner selected B. Calculate terminal commercial revenue automatically at the end of each day, separately from landing, servicing and departure payments.

[Likely] Base commercial revenue on passenger volume and available facilities. Avoid rewarding deliberate delays through longer waits. The formula and eligible facilities remain open.

### D10.14 | Dynamic flight payments

[Certain] Owner selected C. Calculate milestone fees automatically using aircraft size and type, actual passenger or cargo load and required services. The three payment milestones remain separate.

[Likely] Use aircraft size and type for landing and departure. Include actual load and required services in the servicing fee. Exact rates and allocation across milestones remain open. Check comparable aircraft with different loads to ensure fees reflect the work without counting the same service twice.

### D10.15 | Operating expenses

[Certain] Owner selected B. Calculate and deduct operating expenses automatically each day. Show the player a breakdown by category. This decision covers the intended game.

[Likely] Show the purchase price and added daily operating cost before confirming an investment. Expense categories, rates and the preview remain open. Distinguish a daily loss covered by reserves from a negative cash balance after settlement.

### D10.16 | Financial recovery without bankruptcy

[Certain] Owner selected modified D. A negative balance after daily settlement cannot by itself end an appointment or trigger bankruptcy. There is no recovery deadline. Operations and existing commitments continue. Suspend new construction, upgrades and career promotion until financial recovery. Provide warnings and recovery recommendations. Allow temporary deactivation of eligible facilities to cut costs.

[Likely] Define recovery as a nonnegative balance after daily settlement. Test that a player in debt can restore positive daily cash flow without buying upgrades or disabling essential services. Recovery threshold, eligible facilities and consequences of operational or safety failures remain open.

### D10.17 | Career dismissal

[Certain] Owner selected D. Sustained poor operational performance and serious safety incidents can each lead to dismissal from a Career appointment. A negative balance alone remains excluded under D10.16. No change to Endless mode.

[Likely] Use operational efficiency as the primary measure of sustained underperformance. Test whether a well-managed weather disruption could still trigger dismissal through low satisfaction. Indicators, thresholds, warnings, recovery periods, qualifying incidents and retries remain open.

### D10.18 | Career performance indicators

[Certain] Owner selected D. Operational efficiency is the sole performance indicator used for dismissal due to sustained underperformance. Passenger and airline satisfaction influence promotions and career opportunities. Neither can trigger dismissal. Serious safety incidents remain a separate ground for dismissal under D10.17.

[Likely] Test whether a player who meets the efficiency target during a storm remains safe from performance dismissal even when both satisfaction ratings fall. Efficiency thresholds, warnings and recovery rules remain open.

### D10.19 | Formal performance probation

[Certain] Owner selected B for Career. Issue a formal warning after sustained underperformance. Give the player three operating days to meet a specified average operational efficiency. D10.18 still applies. Passenger and airline satisfaction affect career opportunities, and financial difficulties alone cannot cause dismissal. Serious safety incidents remain a separate path.

[Likely] Keep the warning trigger separate from the three-day recovery window. The trigger, target average, calculation and precise consequence of failing probation remain open.

### Art Bible v1.0 | Technical review handoff

[Certain] Read-only review completed in chat. Owner selected A. Planning may cover the full intended game now. The shared Cairo compatibility trial must pass and be reviewed before bulk art production can be authorized. The trial is independent of Iteration 01. An Art Codex planning prompt was provided to the owner. No trial, production, implementation or additional session was launched by this review.

[Likely] Plan a measured aircraft, tug, gate, bridge proxy (TM03), stand and Cairo site together. Validate fit, material masks and reimport, animation independence and actual Windows and undocked handheld performance before scaling up. Reconcile airline and tower variants before estimating effort. Aircraft Review 01 and specialist naming remain parked.

### D10.20 | Difficulty and performance warnings

[Certain] The Career formal performance warning trigger varies with the difficulty selected by the player. D10.19 still gives three operating days for recovery. The trigger rules and values for each preset remain open.

### D10.21 | Career warning rules by difficulty

[Certain] Owner selected C. Difficulty sets both the daily operational efficiency cutoff and how often the player must fall below it to trigger a formal Career warning. Recovery lasts three operating days across all presets.

[Likely] Initial tuning proposal, pending testing. Count days below the cutoff in a rolling window of operating days. Easy 40% (5 of 7), Normal 55% (3 of 5), Hard 65% (2 of 4), Expert 75% (2 of 3). The recovery target remains open.

### D10.22 | Career recovery target

[Certain] Owner selected A. The player passes Career probation if average operational efficiency over the three recovery operating days meets or exceeds the daily cutoff for the selected difficulty. The proposed preset values remain provisional.

[Likely] Test a three-day average exactly at the cutoff and one just below it. The averaging method remains open.

### D10.23 | Workload-weighted recovery average

[Certain] Owner selected B. Weight each recovery day by achievable workload under D10.1 and D10.2. Divide the sum of daily efficiency times daily achievable workload by total achievable workload across the three operating days. Apply the D10.22 cutoff.

[Certain] Example with achievable workloads of 20, 100 and 80 and efficiencies of 90%, 40% and 50% gives 49%. The workload unit and treatment of zero-workload days remain open.

### D10.24 | Failed performance probation

[Certain] Owner selected A. At the end of the third recovery operating day, immediately dismiss the player from the current Career appointment if the D10.23 workload-weighted average falls below the D10.22 cutoff. No extra warning or extension. Career progression after dismissal remains open.

### D10.25 | Safety incidents and player responsibility

[Certain] Owner selected D. Only aircraft losses and aircraft collisions attributable to player decisions qualify for Career dismissal on safety grounds. Unavoidable incidents and near misses alone do not qualify. Attribution criteria and D06 retries remain open.

[Likely] Review earlier decisions as well as the final opportunity to intervene. A shift checkpoint may already contain an unavoidable outcome if the decisive command occurred in the previous shift.

### D06.1 | Career safety retries

[Certain] Owner selected D. The selected difficulty determines the retry allowance for qualifying Career safety incidents under D10.25.

[Likely] Proposed retries per appointment are unlimited on Easy, three on Normal, one on Hard and none on Expert. A same-shift replay with identical conditions needs a fallback if the decisive action occurred before the checkpoint.
