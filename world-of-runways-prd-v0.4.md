---
id: world-of-runways-prd-v0-4
type: plan
title: "World of Runways: Airport Director — First Playable PRD v0.4"
status: draft
created: 2026-12-24
updated: 2026-12-28
tags: [area/inbox, type/plan]
---

> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. This document is a historical reference.

# World of Runways: Airport Director

## First playable PRD

**[Certain] v0.4 | 28 December 2026 | Draft for owner sign-off.** This is the scope and acceptance record for the first playable. The [GDD](world-of-runways-gdd-v0.4.md) describes the wider game. The comparison projects demonstrate individual techniques. Production work awaits explicit PRD approval.

**[Certain] Product.** A newly promoted Airport Director manages traffic during shifts and invests between days. Cairo International (CAI) is the first development map and a mid-career appointment. Use an original, simplified layout. The experience targets 75% real-time traffic control and 25% management.

**[Likely] First playable question.** Can a player spot a conflict on final, choose whether to release a departure, and later recognize how yesterday's investment changed that decision? After a quiet opening, the match-day charter wave should make gate capacity, early warning or recovery time matter.

**[Certain] Reading key.** [Certain] records existing decisions and observed facts. [Likely] identifies design proposals for this revision. [Guessing] marks test settings and numerical targets that need validation. A label covers the following list or table until the next label.

### Direction for this revision

| Topic | Basis for the draft |
| --- | --- |
| D04 | [Certain] The original Godot choice was reopened for a comparison. Both trials ran. [Likely] Use Godot 4.8 .NET, real-time 3D and Forward+ for the first playable. Retain Unreal as a reference. |
| D05 | [Likely] Use C# as the primary language. Keep the simulation in a plain .NET 10 library, with Godot C# handling presentation. Revisit another language only for a specific problem. |
| Launch | [Certain] Windows PC through Steam comes first. [Likely] Target handheld PCs for validation. Test with a local Windows release export, without Steam integration. |
| Later devices | [Certain] The prior plan included Android and iOS phones and tablets in one adaptive codebase. [Likely] Change those releases to conditional opportunities after PC validation. Preserve the shared rules and input design either way. This change needs owner confirmation. |
| Decision limit | [Certain] Console support, cross-device saves, minimum hardware, release date, price and launch airport count remain open. |

**[Likely] Why Godot.** The fixed camera and independent simulation favor a small, testable project. The existing Godot trial includes landing, selection, lighting and a Windows export. Unreal demonstrated stronger control over some lighting effects and live Blueprint automation. The trials did not measure relative packaged performance. Reopen the choice for a reproducible blocker that persists after profiling, or if the camera or platform requirements change.

### Product rules carried into the test

**[Certain]** The following decisions constrain the design. The scope below identifies which ones need a playable example now.

| Area | Agreed behavior |
| --- | --- |
| Runway | Arrivals approach automatically. The player can redirect them. Any aircraft can use any open runway in either direction. Safe simultaneous use is legal. Physical contact is an incident. Emergency recovery closes both directions. |
| Ownership | Issue orders between operational days only. Queue jobs in compatible construction zones. Work consumes simulated hours. Some projects disrupt operations. Start with one crew. Additional crews unlock later. |
| Calendar | Show local time, weekday, operational week and regional season. Display today and six following days. Omit real dates, months and years. Weather outlook becomes less precise with distance. |
| Demand | External events and emergencies are mandatory. Respond through sequencing, rerouting or feasible individual diversions with consequences. Airline contracts are optional. |
| Art | Real airport names, simplified layouts, fictional regional airlines and distinct commercial liveries. Color alone never carries flight status. |
| Career | After linear appointments, the player must transfer, choosing from at least two equivalent offers with different operating conditions. A completed airport can continue in endless. |
| Seasons | Campaign sets the local seasonal profile. Endless permits a starting selection. Regional daylight, weather and weekday traffic drive differences. |

### Problem and success criteria

**[Likely]** Automatic approaches may leave too little to do. Departure management may become repetitive. The first playable must show that anticipating conflicts is rewarding, a mistake is understandable and an airport investment changes the player's next decision.

**[Guessing] Proposed observations with five first-time players.** These are qualitative acceptance targets, not market evidence.

| Observation | Target |
| --- | --- |
| Explain the objective after one minute | 4 of 5 |
| Complete the short scenario within three attempts | 4 of 5 |
| Explain the cause of a witnessed failure | 4 of 5 |
| Voluntarily replay without prompting | 3 of 5 |
| Describe a meaningful runway timing decision | 3 of 5 |
| Explain their investment and identify its effect on day two | 3 of 5 |
| Identify tomorrow's event and explain one preparation choice without coaching | 4 of 5 |

### Scope and constraints

**[Likely] Step 1 — prove traffic control.** A simplified section of Cairo International, one bidirectional runway, two gates, one aircraft type and a short repeatable scenario. Include automatic arrivals, manual rerouting and holding, departures, collision warnings, fuel exhaustion, a temporary closure, wind and immediate retry. Test safe shared use and a deliberate conflict with the same layout. No economy or campaign infrastructure yet.

**[Guessing] Scenario seed.** Start with one departure ready and six scripted arrivals across roughly three minutes. Include a quiet interval, a converging pair and a late recovery opportunity. At one test point, an arrival touches down in 12 seconds and a departure needs nine seconds to clear. Repeat with a tailwind that pushes clearance beyond touchdown. Judge physical separation from trajectories. Crossing the timing threshold alone must never trigger a collision.

**[Likely] Step 2 — prove ownership.** Add a second aircraft type, two abbreviated operational days, day and night, wind, heat or dust, revenue, satisfaction, shift saves and one crew. Use two original placeholder liveries on a shared airframe. Present one mandatory charter surge and one optional route offer with the expected additional movements. Limit the route trial to the next operational day. Include one diversion opportunity and show its cost.

**[Guessing] Step 3 — make the choice observable.** Start Monday at 06:00 in Cairo's summer profile. Tuesday at 06:00, enter daily planning with enough cash for one purchase. Test a gate (16 hours, temporarily slower taxi), radar (18 hours, earlier warnings) or emergency station (12 hours, shorter closure). The station uses a shorter test duration than the wider design's 30-hour proposal. Show expected local completion times of Tuesday 22:00, Wednesday 00:00 and Tuesday 18:00 respectively. Script the decisive surge after midnight, still within the second operational day. Include a recovery scenario to expose the station's benefit. Give the separate queue test enough funds for two jobs.

### Seven-day calendar and clock

**[Likely]** Keep the seven-day view even in a two-day test. Seed enough future activity for every rollover. Later days are forecast previews, not seven playable missions. Include upcoming events, accepted flights and crew milestones. Distinguish weather uncertainty from confirmed commitments. Show next planning time and the weekday on overnight completion estimates.

**[Guessing] Example at the first planning decision · CAI · Week 3 · Tuesday 06:00 · Summer**

| Day | Forecast | Schedule |
| --- | --- | --- |
| Tue | Heat peaking at 14:00 | Crew available, football final tonight |
| Wed | Dust likely before dawn | Charter peak at 01:00, optional route if accepted |
| Thu | Possible wind | Routine local demand |
| Fri | Dust risk | Scheduled delegation |
| Sat | Warm outlook | Charter group |
| Sun | Wind possible | Routine local demand |
| Mon, Week 4 | Broad heat outlook | Planned maintenance |

**[Likely]** Advance weekdays at local midnight. A 06:00 operational handover settles the day and opens planning once. Midnight alone never issues a second payout or opens construction. Freeze simulated time during planning. Show events spanning midnight as one continuing commitment.

### Timing and exclusions

**[Guessing] Test calendar.** Use two three-minute shifts per day in the abbreviated fixture, each representing 12 simulated hours. This intentionally compresses time to 15 seconds per simulated hour. Keep flight timing separately tunable and clearly label the test clock. Compare with the four-shift, 16-minute regional model before setting final pace.

**[Likely] Out of scope.** Multiple production regions, complete seasonal simulation, snow clearance, detailed ground routing, second runway construction, a full economy, all incidents, production graphics, music, achievements, multiplayer, daily leaderboards, shareable route posters, persistent background airports and mobile distribution.

**[Likely] Deferred to later milestones.** The test includes one Cairo summer profile. Add other airports, campaign promotions, endless transfers, live season selection, additional crews, a full contract system, diplomatic scoring, fighter escorts and airshows after the core decisions work. Changing annual seasons and real-world calendar simulation are outside this approval.

### What the player does in Cairo

**[Likely] First encounter.** Start in the operating view. Show the arriving callsign, runway end, wind, touchdown estimate and a ready departure. Allow the automatic arrival to complete if the player does nothing. Ask for a decision through traffic pressure rather than a forced tutorial click.

1. Select the departure and compare its expected clearance time with the inbound flight. Allow a safe overlap. Show the predicted conflict location when a path is unsafe.
2. Wait, release the departure, or select the inbound aircraft and draw a revised route. Preview before committing. Cancel restores the previous order. Explain invalid or late commands.
3. Keep the aircraft, warning, available correction and time remaining visible throughout drawing. Update projected movement when wind, fuel or the route changes. Keep the selected runway end unless the player changes it or a closure requires intervention.
4. After an incident, show the last actionable warning, the commands and where contact occurred. Offer the same seed for retry. Apply the outcome selected under D06.
5. At handover, compare project finish times with the next wave. During the surge, show the actual consequence, such as an arrival using a newly opened gate. End after day two with a brief report and replay.

**[Likely] Control scope.** Route drawing is for inbound flights. Use predefined taxi links, two starting stands, an overflow position and one departure clearance action. Use the same command interface for mouse and future touch. Panning or zooming must not commit a route. Show the aircraft's intentions without requiring hover. Optional assistance is available by player choice across devices. Record the aid setting with each test. Specific aids and defaults remain open.

### Technical constraints and tests

**[Likely] Simulation.** The core owns traffic, routes, fuel, separation, incidents, airport occupancy, clock, weather effects, finance and work orders. It accepts tick-stamped commands and emits read-only snapshots and events. It must build and run its tests without Godot, a display or a renderer. Use stable IDs, ordered commands, a seeded random stream and versioned scenario data.

| Boundary | Required behavior for review |
| --- | --- |
| Time | Advance on fixed simulation ticks. Interpolate visuals between snapshots. Use separate conversions for movement seconds and the compressed local calendar. Freeze both during planning. |
| Geography | Keep horizontal position, altitude, speed and heading in the simulation. Use meters and seconds internally. Convert to the Godot X/Z plane and Y elevation in one adapter. Map pixels, mesh pivots and shadow positions never determine contact. |
| Conflicts | Predict and resolve from the same flight rules. Test swept paths within a tick and vertical clearance during flare and rotation. Record a single incident per contact. |
| Airport data | Load the active airport's graph, stand IDs, zones, weather profile, schedule and presentation references. Validate unreachable stands and missing IDs before play. Other airports stay inactive. |
| Persistence | Store schema and scenario versions, tick, random state, accepted orders, active movements, timers, contracts, financial ledger and job queue. Reject unsupported saves with a readable reason. Verify a round trip at shift boundaries. |
| Presentation | Render the approved Cairo-06 look from a vertical orthographic camera at 1x to 2x. Show wind, remaining fuel, closure timer and warnings over weather. Communicate status with shape or text as well as color. |
| Adaptive quality | Reduce decorative traffic, particles, shadows or reflections first. Keep active flights, simulation rules, forecast commitments, visible hazards and warning authority identical. |

**[Guessing] Initial timing.** Try 30 simulation ticks per second. Compare the same recorded commands at 30, 60 and 120 render FPS. Require matching event order and final simulation state on the same build. Tune tick frequency against measured contact errors and CPU cost.

**[Likely] Art and content.** Use the shared Cairo kit and inexpensive placeholders for this test. Preserve Blender masters, export versioned GLBs and record source, usage rights, scale, axes and semantic material names. Separate operable buildings and markings from terrain. Reimport a livery after reordering material slots and verify only the chosen instance changes. Final city art, finished liveries and a general asset generator are outside this scope.

### Implementation plan after sign-off

**[Likely]** Stop at each failed test and address the cause before expanding content.

| Stage | Deliverable | Exit evidence |
| --- | --- | --- |
| 0. Reproducible project | Confirm the repository boundary and Git/LFS coverage for selected source binaries. Keep caches, builds and comparison frames outside version control. Pin the .NET editor, SDK and matching export templates. | A clean checkout runs the core tests and exports a Windows smoke build. Preserve both experiments. |
| 1. Traffic | One short encounter from Step 1, a fixed seed, selectable flights, route preview and retry. | Replay a safe pass, a genuine contact, a successful intervention and a closure. Explain each result from the event log. |
| 2. Load and readability | Replay representative traffic with the operational HUD. Compare day and night. Use a short wet-surface study for rendering risk only. | Record desktop and handheld timings. Identify the limiting subsystem and check that the player can still identify the threat. |
| 3. Ownership | Add the two-day fixture from Steps 2 and 3, construction and save/reload. | Compare the same surge after different investments. Reconcile every charge and completion with the event log. |
| 4. Player review | Export a Windows build for first-time players. | Record observations against the success criteria, failed cases and proposed changes before adding another airport. |

**[Likely] Engineering workflow.** Review AI-assisted changes as small diffs. Run core tests on each change. Exercise seed replay, save compatibility and Windows export in automation. Keep one reproducible failing scenario for each fixed gameplay defect. Document tool versions, manual checks and recovery points. Do not publish builds or upload source assets as part of this scope.

### Performance and visual validation

**[Certain] Evidence boundary.** The corrected comparison used matched flight transforms and offline frame capture. The Godot release timing used an offscreen loop without normal presentation. Neither measures a busy playable airport. A packaged Unreal comparison and an undocked Radeon 890M result are still missing.

**[Guessing] Proposed engineering targets.** These are initial budgets for testing, not minimum system requirements.

| Device | Workload and target |
| --- | --- |
| Legion Go 2 with external RTX 5070 Ti Laptop | Native 2560 x 1440, high preset. Target 60 FPS with average frame time at most 16.7 ms and p99 at most 25 ms. |
| Undocked Legion Go 2, Radeon 890M | 1920 x 1200, medium preset, fixed documented power mode. Try the same 16.7 ms average and 25 ms p99. Report a lower preset separately if this fails. |

**[Likely] Protocol.** Run a packaged Windows build on screen, with editors closed. Verify active GPU and power mode. Record build, driver, resolution, AA, scaling, cap, VSync, weather, counts and seed. Warm up, then repeat a 60-second path three times. Report each run's average and p99 displayed frame times, CPU simulation time, GPU time, RAM, VRAM, load time and build size. Repeat a sustained session on the handheld to detect throttling. Capture screenshots at both zoom limits. Test 16:10 for clipping and input alignment.

**[Guessing] Load cases.** Begin with the actual scenario, up to four simultaneous airborne arrivals, two stands and one departure. Scale only after checking readability. Use 10 to 20 visible aircraft as an exploratory density case. A separate synthetic test may use 50 simulated aircraft, 100 service vehicles and 300 cars. Report visible counts separately from simulated counts. Distinguish decorative movement from real routing and separation work. Do not require 50 visible jets on the Cairo slice.

**[Likely] Failure response.** Profile simulation, drawing, lighting and UI separately. Retest the same seed after each change. Lower visual cost without changing gameplay. If the handheld target remains out of reach, review hardware scope and the measured cause before commissioning another engine test.

### Acceptance cases

**[Likely]** Test these before adding content.

- [ ] A player who does nothing sees an aircraft approach and land. A manual route or direction override changes its path.
- [ ] Two aircraft share a runway safely in a reproducible run. A second run creates real contact. Opposite-direction orders are accepted.
- [ ] A last-second climb cannot erase an actual collision. An altitude-separated crossing never causes a false incident.
- [ ] An avoidable collision is forecast while at least one corrective action is still available. The player can explain what happened.
- [ ] A forced landing blocks both directions for the full recovery period. Reopening restores eligibility. No penalty for a clean close pass.
- [ ] A weather change lengthens runway use without disqualifying an aircraft. Critical data stays readable at night.
- [ ] A full gate area can clear when a departure is dispatched. Automatic taxiing cannot trap all aircraft indefinitely.
- [ ] The planning menu opens between days only. Two queued projects execute in order. A new gate can serve an aircraft mid-shift.
- [ ] Save, retry and reload preserve traffic, construction and money without duplicating income or progress.
- [ ] The same next-day scenario exposes a meaningful difference between two upgrade choices.
- [ ] If recovery mode is tried, a one-runway closure scenario has a viable response. Compare comprehension and replay interest against immediate failure.
- [ ] Week 3 Sunday rolls to Week 4 Monday. The calendar still shows exactly seven distinct consecutive weekdays with no calendar dates. Use a separate time-boundary test.
- [ ] Midnight rolls the forecast once. Construction continues. Only the operational handover opens planning and settles accounts.
- [ ] A weather update changes the outlook without moving the football final. No unannounced emergency appears in advance.
- [ ] Declining the route removes only its proposed traffic. The external event still occurs. Accepting the route adds the promised movements once.
- [ ] Two commercial flights share a silhouette but have recognizable liveries. The player can distinguish airline, direction and emergency state at night.
- [ ] The gate, radar and station each finish before the decisive test wave in separate runs. Compare the same traffic and forecast.
- [ ] A feasible diversion shows its cost. Insufficient fuel prevents an impossible diversion without canceling the event.
- [ ] Cancel a reroute while a warning is active. The previous order survives and the hazard stays visible. A late or invalid command gives a reason and leaves the aircraft on its last valid route.
- [ ] Run the same seeded command log without graphics and at each test frame rate. Compare event sequence, money, position, incidents and finish times. Reload at a shift boundary and compare again.
- [ ] At 1x and 2x on 16:9 and 16:10 displays, select a moving aircraft near a gate and draw a route without clipping the fuel readout, runway end, warning or cancel action.
- [ ] Load the same scenario at high and reduced visual quality. Confirm the same consequences and warnings. When touch is prototyped, repeat identical commands with the same assistance settings.
- [ ] Verify day, golden hour and night captures against normal rendered frames. Flush pending sun transforms in scripted capture before comparing shadows.
- [ ] From a clean checkout, run core tests and produce a Windows release export. Attach timings for both hardware configurations, state every missed target and record a decision before expanding scope.

**[Likely] Stop rule.** If players wait passively, first change encounter timing and decision clarity. If players cannot explain a collision, fix its warning or geometry. If upgrades do not alter play, revise the bottleneck. More airports will not resolve these problems.

## Open questions before implementation

**[Certain]** These items have not received final approval. Earlier recommendations should not silently become requirements.

| Priority | Decision to settle | Leading proposal for evaluation |
| --- | --- | --- |
| Before prototype | D04 and D05 | Confirm Godot 4.8 .NET, C# and the independent simulation. Confirm a Windows Steam launch and whether mobile delivery becomes conditional. |
| Before prototype | Success criteria | Confirm the player test, performance budgets and whether a missed handheld target blocks the next milestone. |
| Before prototype | D06 incident outcome and warning authority | Compare immediate retry with severe recoverable penalties. Keep predictions advisory except on a hard closure. |
| Before prototype | Flight control details | Set commitment and go-around limits, route endings, separation geometry, low-altitude transitions and ground waiting. |
| Before prototype | D17 recovery exceptions | Define fuel reach, committed aircraft at closure, diversion eligibility and incident stacking. |
| Before first playable | D39 clock and D07 handovers | Choose dynamic regional timing and persistence versus quotas. Decide what happens to unfinished flights and scheduled overnight parking. |
| Before first playable | D10 economics and failure | Choose replay revenue, failure threshold, cash costs, confidence versus satisfaction, retries and rewind. |
| Before first playable | D40 and D44 scheduling | Set queue funding, cancellation, prerequisites and minimum operable capacity. |

## Sign-off

**[Certain] Pending owner review.** Approve or amend the stack, platform commitment, staged scope, success criteria and decisions marked before prototype. Record the outcome, date and any exceptions. Settle the remaining first-playable rules before adding the second day. This draft authorizes no build, release, purchase or public upload.

**[Likely] Scope limit.** End the playable after the second operational day. Use the [GDD](world-of-runways-gdd-v0.4.md) for the wider career and future systems. Resolve conflicts in favor of this fixture for the test only.
