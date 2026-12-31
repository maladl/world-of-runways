---
id: world-of-runways-gdd-v0-4
type: plan
title: "World of Runways: Airport Director — Game Design Document v0.4"
status: draft
created: 2026-12-24
updated: 2026-12-28
tags: [area/inbox, type/plan]
---

> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. This document is a historical reference.

# World of Runways: Airport Director

**Game Design Document v0.4 | 28 December 2026 | Draft for review**

**[Certain]** A newly promoted Airport Director starts at a small airport and earns appointments at tougher locations. The player directs traffic during shifts and builds between days. The calendar shows seven operational days without real dates. Cairo International is the first development airport and a mid-career assignment.

> A departure is ready. An arrival is on final. Rain has lengthened both runway rolls. Can you get the departure airborne before the arrival catches it? Tonight, do you spend your only construction crew on drainage or another gate?

**Reading key.** [Certain] identifies decisions explicitly made in discussion or facts documented in the December drafts. [Likely] marks a design recommendation or hypothesis. [Guessing] marks untested numbers and estimates. Each label covers the following section, table or example until the next label. **Open** means a decision is still required. No balance values have been playtested.

**Contents** · [Decisions](#1-decision-register) · [Flight control](#2-flight-control) · [Incidents](#3-incidents-and-recovery) · [Time and weather](#4-time-and-weather) · [Construction](#5-construction-and-economy) · [Modes](#6-campaign-and-endless) · [Presentation](#7-presentation-and-readability) · [Technology](#8-technology-and-production) · [First playable PRD](#9-first-playable-prd) · [Open questions](#10-open-questions-and-change-history)

## 1. Decision register

**[Certain] Decision history.** The register records the owner decisions. D04 also records the later comparison. Section 8 sets out the proposed production stack. The [PRD](world-of-runways-prd-v0.4.md) controls first-playable scope.

| ID | Decision | Meaning in play |
| --- | --- | --- |
| D01 | 75% air traffic control, 25% management | Operational decisions lead. The ratio guides design and imposes no menu timer. |
| D02 | Overhead airport presentation | Fixed vertical orthographic 3D, 1x to 2x zoom. Cairo-06 governs the look. |
| D03 | Automatic approach | Arrivals receive a default runway and approach. The player can override them. |
| D04 | Engine history | Godot was selected, then reopened for paired trials. See section 8 for the proposed return to Godot. |
| D06, D16 | Physical separation | Simultaneous and opposite-direction operations are legal. Sharing a runway or passing close carries no violation penalty. |
| D23–24 | Universal runway eligibility | Every aircraft can use every open runway. No aircraft-length check, runway-length rejection or overrun mechanic. |
| D17, D19 | Emergency landings have consequences | An emergency recovery closes the runway completely. Remaining pavement cannot be used until reopening. |
| D18, D20, D25 | Weather changes performance | Weather can affect timing, fuel and visibility. Wind influences defaults. Weather alone never randomly destroys an aircraft. |
| D30–33 | Construction | Commission work between days. Projects consume simulated operational hours. Selected work disrupts operations. Start with one crew and unlock more. |
| D40, D44 | Scheduling and placement | Queue projects. Choose compatible projects within predefined construction zones. |
| D34–36 | Two modes | Campaign progresses through different geographic airports. Endless develops one chosen airport through tiers. |
| D37–38, D41 | Regional conditions | Each region has its own daylight and weather. Campaign scenarios specify seasonal profiles. Endless permits seasonal selection. |
| D42 | Continue after campaign | A completed campaign airport can become an endless save. |
| D45–47 | Career | World of Runways: Airport Director is the working title. The director advances through appointments. |
| D48–50, D54 | Geography | Real cities and airport names, simplified layouts, geographic variety and an expandable world map. |
| D51–53, D57 | Promotions | Linear introduction, then at least two equally difficult offers with different conditions. Transfer is required to progress. |
| D55–56 | Cairo | Build Cairo first. It appears mid-career. |
| D58–61 | Airlines | Original regional identities and liveries, service preferences and optional commercial contracts. |
| D62–65 | Events | External demand and emergencies are mandatory. Players manage the response. Diplomatic requests affect rewards. Fighter traffic includes escorts, airshows and coordinated movements. |
| D66–68 | Calendar | Seven rolling days, week number, weekdays, local time and seasonal context. Planned events have notice. No date or month simulation. |
| D69–71, D73 | Local profiles | Region-specific climates and weekday patterns. Campaign sets the season. Endless players choose a starting season. |

**[Certain] Still open.** D39 favors regionally variable shifts. Their exact timing is unsettled. D43 release size is open. D72 changing seasons in endless is deferred.

**[Likely] Design test.** Each added feature should improve at least one of five experiences — operational freedom, understandable consequences, ownership, adaptation to local conditions or mastery through timing. The core risk is that automatic approaches leave too little for the player to do.

### The player's day

**[Likely]** Review the forecast, traffic and active work → run a shift → review incidents and save → continue through the day's remaining shifts → settle the daily accounts → commission and queue construction → start the next day. A crew may finish work during a shift. Its next queued job starts automatically. No purchasing between shifts within the same day.

## 2. Flight control

**[Certain]** The player owns the timing of aircraft movements. A departure can use a runway while another aircraft lands, even from the opposite end. An occupied runway remains open unless emergency recovery closes it. Physical contact, shared occupancy and a forecast conflict are three different events.

**[Likely] Proposed control contract.** An untouched arrival selects an open runway using approach distance and wind preference, then proceeds to landing. It does not negotiate spacing. Display intended direction, expected touchdown and any conflict early enough to change the outcome. Keep an explicit override when the wind changes. An automatic reassignment must never silently replace a manually drawn route.

| Aircraft state | Player action | Result |
| --- | --- | --- |
| Inbound | Select aircraft, then a runway end | Override runway and direction. Preview the route before committing. |
| Inbound before commitment | Drag a path | Follow the line. End on an approach or runway to join final. End elsewhere to circle there. |
| Holding | Draw again or choose a runway end | Leave the hold. Fuel continues draining. |
| Final | Select go-around while available | Abort landing, climb out and hold. Show the last safe cancellation point. |
| Landed | Automatic taxi | Use a predefined route to an available gate. Show the next waiting position when full. |
| At gate | Automatic service | One turnaround timer. The same aircraft becomes a departure. |
| Ready | Select aircraft and departure end | Taxi to the corresponding hold line. Patience drains until airborne. |
| Holding short | Take off, or optionally line up | Start the departure sequence or enter the runway and await clearance. |
| Lined up | Take off or return to hold | Roll immediately or vacate with a visible delay. Once rolling, the order is final. |
| Airborne departure | Automatic climb and exit | Count the departure once. Continue checking airborne conflicts until safe exit. |

**[Likely] Keep the prototype smaller.** Test a single take-off action first. Add separate line-up and back-to-hold controls only if pre-positioning creates a useful decision. Test slow, normal and fast approach commands later. Keep drawing exclusive to inbound aircraft. Pause, slow motion while drawing, accelerated time during quiet periods and rewind need independent tests.

### Ground movement and gate pressure

**[Likely]** Start with two gates, predefined taxi routes and one visible overflow position. If all gates are full, an arrival can wait there. If the overflow is full, show the predicted runway blockage before touchdown. A blocked exit can leave an aircraft on the runway without creating a collision by itself.

Reserve a reachable destination as well as the path to it. Prioritize clearing arrivals while guaranteeing a departure can leave a full apron. Test a full airport with an inbound waiting, an outbound ready and no spare gate. Edge reservations alone cannot guarantee progress. Avoid a free-form routing system in the prototype.

### What counts as a collision?

**[Likely]** Use visible aircraft bounds and a compatible altitude state. An overhead crossing at separated heights should be safe. During rotation and flare, aircraft must remain vulnerable near the ground. Compare motion across a simulation step so fast aircraft cannot pass through one another between checks. Use the same geometry and movement rules for prediction, incidents and replay. Latch one incident per contact.

| Situation | Expected ruling |
| --- | --- |
| Arrival touches down behind a departing aircraft and stays clear | Legal, no penalty |
| Aircraft use opposite ends and remain separated | Legal, no penalty |
| Projected overlap disappears after a player redirect | Clear warning, no penalty |
| Two silhouettes overlap on the map at safely separated heights | No collision |
| Aircraft physically overlap at conflicting heights | Record an incident. Apply the selected consequence from section 3. |
| A runway is closed for emergency recovery | Reject new movements and show remaining closure time |

**[Guessing] Initial tuning candidates.** Start with an eight-second conflict preview and four airborne arrivals at most. Warn sooner if the last effective intervention would otherwise precede the warning. The old 18-unit center-distance rule is a comparison value only. Test it against aircraft-shaped bounds. Keep the limit configurable per airport and avoid increasing traffic automatically when radar improves.

### Aircraft differentiation

**[Likely]** Differentiate by speed, fuel, turnaround, patience and time on the runway. Aircraft can use any open runway. Adding a new category should change a player decision.

**[Guessing]** Candidate timings in real seconds of active play at normal speed. Start with Commercial A. Fuel and patience are inherited from v0.1 where available. A dash means unset.

| Type | Take-off | Landing | Turnaround | Fuel | Patience |
| --- | ---: | ---: | ---: | ---: | ---: |
| Trainer | 5 | 5 | 15 | 100 | 120 |
| Private jet | 7 | 7 | 20 | — | — |
| Commercial A | 9 | 10 | 30 | 85 | 90 |
| Commercial B | 12 | 14 | 45 | 75 | 75 |
| Heavy | 16 | 18 | 60 | — | — |
| Cargo | 18 | 20 | 75 | — | — |

## 3. Incidents and recovery

**[Certain]** The original GDD ends the shift after a physical collision. The discussion raised severe recoverable penalties as an alternative. **The replacement rule has not been approved.** Mandatory runway closure for emergency recovery is confirmed independently of that decision.

### Separate an incoming emergency from fuel exhaustion

**[Likely]** An external emergency arrives with a disclosed deadline. Reward a timely safe landing. Do not charge the player for the initial fault. A rejected take-off can obstruct the runway without a player mistake. Use the same recovery system for a disabled aircraft regardless of cause.

**[Guessing] Proposed fuel sequence**

1. At appearance, start fuel burn. Show amber at 30 seconds, red at 20 and mayday at 10. Stop consumption at touchdown.
2. During mayday, highlight reachable runways and the predicted forced-landing trajectory. Allow the player to change the target while fuel remains.
3. At zero, attempt a forced landing on a reachable open runway. The v0.1 emergency range of 300 map units is a test value. A moving aircraft already on the runway poses a physical hazard. Occupancy alone is insufficient to cause a crash.
4. If no open runway is reachable, record an aircraft loss. Decide whether it ends the shift under the same policy as a collision. No teleporting through a closure.
5. After a successful forced landing, score no landing or departure revenue, deduct 15 satisfaction, dispatch rescue vehicles, close for 20 seconds and tow the plane away. It never becomes a departure.

### Two policies to compare

**[Likely]** Test one identical scenario with both policies. **A** ends the shift, explains the collision and offers a retry. **B** keeps operations running after a severe incident, with failure at the satisfaction threshold. In both cases preserve the airport investment. Defer a separate hardcore mode.

**[Guessing] Policy B tuning sheet.** Use satisfaction as the confidence measure for the test. Avoid a fourth meter unless confidence needs to behave differently. All figures below remain provisional.

| Incident | Satisfaction | Score | Operational effect |
| --- | ---: | ---: | --- |
| Safe close pass | 0 | 0 | None |
| Player go-around | −5 | −50 | Retry approach, fuel continues |
| Forced landing with recovery | −15 | −150 | 20 s closure, lost flight income |
| Scripted rejected take-off | 0 | 0 | 20 s closure |
| Runway collision | −35 | −1,000 | 45 s closure, recovery cost to tune |
| Mid-air collision | −50 | −1,500 | Close only affected infrastructure |

**[Certain] Balance conflict.** With the inherited starting satisfaction of 70 and failure at 20 or below, a −50 mid-air penalty fails a fresh shift immediately. A −35 runway penalty leaves 35. If both incidents should be recoverable from the starting state, reduce the mid-air deduction below 50 or change the threshold. A −1,000 score penalty may erase a whole short scenario. Compare it with actual shift earnings before adoption.

**[Likely] Recovery test.** Close the only runway for 45 seconds with arrivals carrying 15, 25 and 35 seconds of fuel. Give the player a visible diversion option before fuel becomes insufficient. A diversion exits the map, forfeits flight revenue and can have a reduced satisfaction cost during closure. If no action can save those aircraft, tune the warning, scenario or diversion rules before shipping recovery mode.

For closure, suspend new runway clearances. Reassign or hold automatic inbound traffic and initiate a go-around when still possible. Show a clear reason for any safety intervention. Resolve already rolling or irreversibly committed aircraft using physical movement. Define what happens if a second incident extends the closure. Rescue upgrades may shorten recovery but should leave a meaningful penalty.

## 4. Time and weather

**[Certain]** Use a rolling seven-day calendar. Display the airport, operational week number, weekday, airport-local time and regional season. Include the current day and the following six days. Omit dates, month names and years. Climate follows the selected local profile. Cairo can feel like summer without simulating July.

### Operational calendar

**[Certain]** Campaign sets a season by assignment. Endless lets the player select a starting season. Weather and daylight come from that airport's profile. Weekday traffic patterns can vary by airport. No common worldwide weekend is assumed. The seven-day view combines weather, expected traffic, scheduled events, accepted airline commitments and construction milestones. Near-term weather is more precise than the outlook. Confirmed commitments remain visible when forecasts change.

**[Likely]** Use a Monday–Sunday week. Advance the displayed weekday at local midnight. Keep a separate operational handover for construction and settlement so crossing midnight never opens a second planning window. Show the next handover time. Label cross-midnight events once with their full span and show their continuing impact on both days. On the planning screen, allow comparing a project's completion time with the event it is meant to support.

**[Guessing] Example · Cairo International · CAI · Week 3 · Monday · 06:00 · Summer**

| Local day | Weather information | Confirmed activity or expected pressure |
| --- | --- | --- |
| Mon | Heat peaks at 14:00 | Gate extension underway |
| Tue | Hot afternoon likely | Gate opens at 14:00 |
| Wed | Possible high winds | Official delegation expected at 17:00 |
| Thu | Dust risk | Accepted commercial service begins |
| Fri | Hot, visibility uncertain | Football final, charter arrivals |
| Sat | Warm outlook | Post-match departure surge |
| Sun | Wind possible | Regular local schedule |

**[Likely]** Give today timed conditions, tomorrow a high-confidence forecast, days three and four probable conditions and days five through seven a broad outlook. Show scheduled traffic separately from estimated volume. Unexpected emergencies are revealed when they occur. A weather station can improve advance information. During the first playable, profiles stay fixed. Annual progression, leap years, global synchronization, time-zone conversion and astronomical calculations are out of scope.

**[Likely] Proposed clock.** Treat a shift as an operational period. Calculate lighting separately from local sunrise and sunset. An Arctic morning departure rush can take place entirely in darkness. Review the rolling forecast before construction decisions, then show a countdown before an operational change. Let the player save at shift boundaries. Planning, pause and loading freeze simulation time.

**[Guessing] Regional timing experiment.** Four shifts per 24-hour day, three to six real minutes each. Each full day lasts 16 active minutes at normal speed. One simulated hour takes 40 seconds. A 12-hour project therefore takes eight active minutes everywhere. If time accelerates, advance flight, weather, construction and warning clocks together.

| Profile | Sunrise–sunset | Morning | Midday | Evening | Night |
| --- | --- | ---: | ---: | ---: | ---: |
| Porto | 06:00–18:00 | 4 min | 4 min | 4 min | 4 min |
| Heraklion | 05:00–20:00 | 4 min | 5 min | 4 min | 3 min |
| Innsbruck | 07:00–17:00 | 3 min | 4 min | 4 min | 5 min |
| Tromsø winter | 10:00–15:00 | 3 min | 3 min | 4 min | 6 min |
| Tromsø summer | 02:00–22:00 | 5 min | 5 min | 3 min | 3 min |

**[Guessing] Worked example.** Tromsø winter starts at 06:00. Shift boundaries occur at 10:30, 15:00, 21:00 and 06:00. The night shift lasts nine simulated hours, while darkness lasts nineteen. Use illustrative fictional profiles, not astronomical or aviation data.

**[Likely] Traffic rhythm.** Morning starts with full gates and a departure rush. Midday mixes movements. Evening concentrates arrivals. Night shifts favor fewer, heavier aircraft and cargo. Test the mix before imposing categorical restrictions. Keep critical warnings and selected aircraft legible in darkness. Night may offer relief from desert heat.

### Weather should change a decision

**[Likely]** Use curated forecasts in the campaign and seeded regional sequences in endless. Give wind an independent direction and strength so it can accompany precipitation. Favor gradual transitions and preserve enough warning for a useful response. Do not silently cancel an explicit runway choice when wind changes.

| Condition | Operational consequence | Player response |
| --- | --- | --- |
| Wind | Headwind shortens rolls. Tailwind lengthens them. Crosswind adds time. | Follow the suggested direction or trade extra occupancy for a shorter approach. |
| Rain | Longer runway occupancy and slower taxi | Leave wider gaps, invest in drainage or rapid exits. |
| Fog | Less advance information | Use radar, clear congestion early and preserve space for arrivals. Avoid automatic spacing penalties. |
| Thunderstorm | Moving cells increase fuel use and impair speed or turning | Route around a cell or accept a predictable cost. |
| Snow | Accumulation slows operations. Plows occupy pavement. De-icing extends service. | Schedule clearing and prioritize winter equipment. |
| Heat and sand | Longer daytime departures, reduced visibility in dust | Shift demand toward cooler hours and improve radar. |
| Diversion surge | A nearby closure generates unavoidable arrivals, some low on fuel. | Reprioritize traffic and divert individual flights where fuel permits. The surge cannot be declined. |

**[Guessing]** Start with a 45-second change warning. Compare eight seconds of arrival notice by day with five at night. Keep conflict prediction consistent at first. Test rain at roughly 30% longer occupancy. Cap combined penalties and verify an escape remains possible in fog at night. Do not apply the discarded runway-overrun rule through weather.

## 5. Construction and economy

**[Certain]** Construction orders are placed **between days only**. Duration is measured in simulated hours. Crews work during operations. Players begin with one crew, queue projects and unlock additional crews. Some projects disrupt operations. Construction zones restrict which structures fit while leaving a choice within the zone.

**[Likely] Daily planning screen.** Show cash, daily results, tomorrow's forecast, traffic, active projects, crews and available zones on a single airport map. Selecting a zone shows compatible projects, price, affected infrastructure, start and finish times, and the expected change in capacity. Commit or skip without a countdown. During a shift, allow inspection of progress only.

**[Likely] Queue proposal.** Reserve funds and the build slot when the order is confirmed. Preview downtime for queued jobs. Start the next eligible job immediately when its crew becomes free. If a prerequisite fails, show the reason and retain the reservation until daily planning. Disable a project combination that would make all operations impossible. Cancellation, refunds, blocked-job priority and unlocking crews remain open.

**[Guessing] Sample catalogue.** Prices are fictional test amounts. Compare with actual daily revenue before using these in a campaign. Earlier per-shift payouts and December price tiers do not calibrate this table.

| Project | Cost | Simulated hours | Operational effect |
| --- | ---: | ---: | --- |
| Overflow parking | 300 | 6 | Absorb one additional waiting arrival |
| Runway lighting | 400 | 8 | Improve night readability or efficiency |
| Weather station | 500 | 12 | Extend the forecast horizon |
| Gate | 800 | 16 | Additional turnaround slot. Adjacent taxi may slow during work. |
| Radar | 1,000 | 18 | Earlier notice. Installation can temporarily reduce coverage. |
| Rapid exit | 1,200 | 24 | Shorter runway occupation after completion |
| Rescue station | 900 | 30 | Shorter emergency recovery |
| Drainage | 1,500 | 36 | Reduce rain penalties |
| Taxiway | 2,000 | 36 | Improve ground throughput |
| Terminal extension | 3,500 | 48 | Temporarily lose one gate to add several |
| Second runway | 6,000 | 72 | Parallel operations and alternate capacity |
| New terminal | 8,000 | 96 | Additional gate zones |

**[Guessing] Worked queue.** At 06:00 a crew starts a 16-hour gate, then an eight-hour lighting job. The gate opens at 22:00, lighting finishes at 06:00 next day. In the 16-minute model the player sees the new gate after 10 minutes 40 seconds. A queue can span days. Work never progresses from real-world waiting.

**[Likely] Mid-shift activation.** Replace the construction visual, remove temporary disruption and register the capacity together. An arrival waiting for a gate can use the new slot without rerouting aircraft already committed to other gates. A retry must restore the saved clock, expenditure, queue and crew state together, preventing duplicate charges or completion rewards.

### Score, satisfaction and revenue

**[Certain]** The December design separates skill score, operational satisfaction and spendable money. It proposed paying only improvements to the best shift result. The discussion raised an alternative of full operational income plus milestone unlocks. The payout change is unsettled.

**[Likely] Proposed test.** Score completed movements using remaining fuel or patience. Satisfaction tracks service quality and incident severity. Daily cash comes from completed operations, with no income for disabled flights. Use achievement requirements to unlock infrastructure if easy shifts can otherwise buy every improvement. Keep expenses, multi-day contracts, replay payouts and perfect safety bonuses out of the first economy test.

**[Likely] Bottleneck check.** A gate should outperform radar in a congested terminal. Radar should be attractive before fog. A rescue station should help after an incident. Avoid bundling more compulsory traffic into a radar purchase. If the second runway is always the best use of cash, revisit traffic mix and costs.

## 6. Campaign and endless

**[Certain]** Both modes share traffic control, weather, daily planning and construction. The career begins with a promotion to Airport Director at a small airport. New appointments get harder, even when the airfield is smaller. A completed campaign airport can continue as an endless save.

| Element | Campaign | Endless |
| --- | --- | --- |
| Purpose | Master a series of local challenges | Develop a single airport over time |
| Environment | Scenario specifies location and season | Player chooses airport and season |
| Proposed traffic | Authored schedules, forecasts and landmark events | Generated demand within tested regional limits |
| Proposed completion | Certification objective for each region | Tier milestones and personal performance goals |
| Proposed save behavior | Retain campaign result and allow replay | Start fresh or copy completed airport into a separate save |

**[Likely] Preserve the original campaign save.** A continuation copies layout, investments, cash, crews, construction progress and unlocked capabilities. Show any campaign-only modifiers that expire. Avoid simultaneous background operation of other airports. Whether all regions are immediately selectable for fresh endless games is open.

### Campaign transfers and airport catalogue

**[Certain]** After the linear introduction, present a variable number of offers at the next career grade, minimum two. Each choice must be comparably difficult and grant equivalent progress. Vary season, weather, daylight and operating patterns. The player must change airports to advance. Endless is the way to keep developing a completed site.

**[Likely]** Compare traffic, spare capacity, visibility, weather, emergencies and airspace. Use the same grade objectives and compare pass rates, attempts, player-reported pressure and incident rates. Equal numbers of flights do not guarantee equivalent difficulty. If only one qualifying airport exists, the branching grade is incomplete. Do not display a false choice.

**[Likely] Proposed world-map sequence.** Porto introduces the job. Heraklion adds coastal winds. The next offers could pair Cairo in summer with Tromsø in winter. Keep airport budgets and infrastructure local. Carry career results between appointments. A four-airport example is not a committed launch size.

| Airport or candidate city | Design role | Distinctive management decision |
| --- | --- | --- |
| Cairo International Airport (CAI) | First development map, mid-career appointment | Prepare for heat, dust, charter surges or diplomatic traffic |
| Porto | First appointment candidate | Add gates or improve turnaround |
| Heraklion | Coastal appointment candidate | Schedule against changing winds |
| Tromsø | Peer to Cairo | Prioritize winter services, lighting and night operations |
| Innsbruck | Mountain expansion | Plan holds around terrain |
| Singapore | Tropical expansion | Invest in drainage or forecasting |
| Hong Kong | Space-constrained expansion | Choose between competing uses of limited land |

**[Likely]** Add airports through a world-map catalogue. Each entry needs a verified city, airport name and codes, original simplified layout, local weather and seasonal daylight, weekday demand, construction zones, airline mix, event pool, campaign grade and endless progression. Clearly describe gameplay adaptation. Additional content must preserve equivalent offers at existing grades.

### Airlines and special events

**[Certain]** Use fictional airline brands inspired by regional colors and motifs. Mix home, regional, international, specialist and charter flights. Airlines have service preferences. Commercial route and capacity agreements are optional. Once accepted, their scheduled flights appear on the calendar alongside other demand.

**[Likely]** Start with common preferences by category. For example, a regional service favors quick turns, a cargo flight has a delivery window and a premium airline values punctuality. Preview the additional movements, term, service target and reward against the forecast and construction queue before acceptance.

| Demand | Player authority | Proposed example |
| --- | --- | --- |
| External event | Cannot cancel the event. Manage its traffic. | Football final, charter wave, celebrity concert or summit |
| Emergency | Must respond. Prioritize, reroute or divert where feasible. | Medical transport, fuel emergency or nearby airport closure |
| Diplomatic request | Choose whether to provide requested spacing. Safe sharing remains legal. | Meeting an exclusive-window request earns a bonus. Missing it affects the event result. |
| Coordinated flight | Sequence related movements within civil operations | Fighter escort, airshow or formation arrival |
| Commercial proposal | Accept or decline before commitment | New route or increased frequency |

**[Likely]** Make VIP, diplomatic and medical status attributes of a flight, separate from airframe type. Announce planned demand early enough to use construction where possible. Give forecast updates without changing a confirmed event. Show the fuel needed to divert, lost revenue and service cost before commitment. A safe near pass alone never triggers a penalty. Avoid compulsory scenarios with no survivable response. Combat is outside scope.

**[Likely] Endless tiers.** Local airfield → regional → domestic → international → major hub. Use operating milestones, sufficient capacity and service quality to unlock additional infrastructure, crews and aircraft. Retain geography-specific land limits at every tier. Avoid increasing visible aircraft solely because a tier advances. Preserve long-term development after failure unless a separate high-risk mode is later chosen.

**[Likely] Shift boundaries remain unresolved.** Fixed handovers with persistent traffic fit the clock better than forcing the airport empty after every shift. Carry aircraft, fuel, service, delays and incident timers across a handover so players cannot abandon departures. Consider scheduled overnight parking and a closed traffic list for final certification challenges. Compare this with a quota or drain-the-airport ending before locking progression.

## 7. Presentation and readability

**[Certain] Visual direction.** Cairo-06 defines cinematic miniature realism. Retain the wider Cairo-05 composition and a fixed vertical orthographic camera with 1x to 2x zoom. Use real-time 3D. Keep roofs and aircraft silhouettes visible from directly above. Compress airport distances while retaining recognizable proportions. Use the roughly 740 m wide test frame, a 38 m aircraft and a 4.5 m car to check relative scale.

**[Likely] How to make Cairo feel alive.** Vary block sizes, roof details, roadside planting and sand encroachment. Break up the street grid around the airport. Keep the five-a-side pitch straight and symmetrical with a circular center marking. Animate apron vehicles around an occupied stand, reduce activity when it closes and keep city movement away from the player's route. Use localized wear on asphalt, patchy sand, concrete joints and restrained vegetation. Put labels and interaction in a separate screen layer.

**[Likely]** Reuse aircraft silhouettes with body, engine, wingtip and dorsal patterns visible from above. Keep callsigns and status symbols separate from paint. For Cairo, compare a blue-and-gold home carrier with a contrasting visiting carrier on the same airframe. A red livery must never be mistaken for a critical-fuel alert. Confirmed visual direction does not require finished artwork for the first playable.

| Priority | Information | Display rule |
| --- | --- | --- |
| 1 | Collision risk, mayday, closure and remaining recovery time | Always legible above weather, with shape, text and optional audio |
| 2 | Aircraft position, heading and runway state | Always visible. Differentiate arriving and departing aircraft by more than color. |
| 3 | Fuel, patience, service and holding | Compact status. Expand a selected aircraft and expose the most urgent flights. |
| 4 | Selected route, projected overlap and time to conflict | Show on selection or immediate threat. Hide unrelated trails. |
| 5 | Construction, forecast details and performance | Inspect on demand. Keep active disruption and imminent weather visible. |
| 6 | Scenery and ambient animation | Suppress when it competes with operations. |

**[Likely] Screen flow.** Mode and airport selection → daily planning or briefing → operational map → shift summary and save → next shift or daily report → planning. During failure, show the offending movement, the last useful warning and retry options. Use directional runway ends and a visible hold point. Avoid controls that depend on hover for a future touchscreen version.

**[Likely] Light and weather.** Use sun direction and shadow length to distinguish time of day. Leave room for highlights on aircraft. Use instanced emissive runway and taxiway fixtures, a small number of apron lights and limited landing beams. For a rain study, vary surface darkness and roughness with a wetness mask. Break sky reflections with puddle edges, ripples and glints. Reduce these effects if runway markings disappear. Test the same scene under normal playback and scripted capture.

**[Likely] Asset pipeline.** Keep editable Blender sources. Export versioned GLBs with consistent scale, pivots and names. Split terrain, operable buildings, construction zones and markings. Share materials and instance repeated props. Map livery regions by semantic names and test reimport after slot reordering. Track provenance and permitted use before accepting any generated or third-party asset.

**[Likely] Sound.** Let brief cues distinguish a new instruction, an escalating conflict and a closure. Keep a visual equivalent for every warning. Lower ambience while urgent alerts are active.

**[Likely] Readability test.** Run a dark, rainy map with four airborne arrivals, a ready departure, occupied gates, a closing runway and active construction. Ask a new player to locate the most urgent aircraft, find a safe action and explain why the runway is unavailable. Reduce clutter before increasing aircraft counts.

## 8. Technology and production

**[Likely] Production direction.** Use Godot 4.8 .NET with Forward+ for Windows PC through Steam. Target handheld PCs during development. Keep the existing Godot and Unreal labs intact for reference. The overhead camera makes aircraft identification, convincing surfaces and legible motion the priorities. Compare packaged builds only if a measured blocker warrants another trial.

**[Likely] Simulation and controls.** A plain .NET 10 C# library advances the clock, traffic, weather, incidents, construction and finances on fixed ticks. It has no Godot dependency. Commands include a stable flight ID and tick. Input adapters turn mouse or touch gestures into the same orders. Godot C# interpolates read-only snapshots, draws previews and plays cues. Validate the route again when released. Cancellation preserves the previous order. Reject expired commands with a reason. Store the seed, command history and schema version for replay.

**[Certain] Platform history.** The owner chose Windows first and later Android and iOS phones and tablets with a shared simulation. Optional assistance belongs on every device. **[Likely] Proposed revision.** Make phone and tablet releases conditional on PC results and device testing. Preserve adaptable input, UI scale, graphics presets and equal rules. Test touch selection, warnings during drawing and a C# export on real hardware before committing to delivery. Console controls and save synchronization remain open.

**[Likely] Content and verification.** Each airport supplies versioned data for its layout, schedules, weather and construction. Load the active airport only. Keep the simulation in meters and seconds. Validate routes and references at load. Pin tools, use Git and LFS for selected binaries, and automate headless tests, replay, save migration and Windows exports. Profile normal and accelerated time separately. Keep stress populations outside the gameplay fixture.

| Milestone | Deliverable | Exit question |
| --- | --- | --- |
| Prototype | One short traffic problem with placeholder art | Does timing a departure around an automatic arrival invite another try? |
| First playable | Two abbreviated days, weather and a construction choice | Does an investment change a decision on the next day? |
| Vertical slice | One polished airport, short campaign and endless continuation | Can a new player understand both modes unaided? |
| Initial release candidate | Geographic variety and at least one real appointment choice after the introduction | Are peer offers equally challenging for different reasons? |

## 9. First playable PRD

**[Certain] Scope authority.** Use the [first playable PRD v0.4](world-of-runways-prd-v0.4.md) for the scenario, numerical fixtures, acceptance cases and approval gate. This summary replaces the embedded draft to keep one test specification.

**[Likely] The director's two decisions.** First, fit a departure around an inbound flight by timing the release, holding or redrawing the arrival. Then spend one day's budget on gate capacity, earlier warning or shorter disruption. Replay the same charter surge to see whether that choice changed which flight could be accepted safely. Explain the consequence in the daily report. The shift gives the investment meaning. The investment changes the next shift.

**[Guessing] Test boundary.** One Cairo runway, two starting gates and two operational days. The short emergency station build in the PRD applies only to this experiment. Reserve promotion, full seasonal changes, multiple airports and endless progression for later milestones.

## 10. Open questions and change history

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
| Before vertical slice | Campaign and endless rules | Set campaign length, transfer snapshot, certification goals, airport availability, tier unlocks and endless failure. |
| Before release planning | D43 product scope | Confirm target regions, weekly availability, asset budget, commercial model and platform testing. |

### Revision trail

**[Certain]** v0.4 incorporates the visual lock, paired engine trials, shared platform rules, proposed C# production architecture and linked PRD. The older effort estimates predate the 3D workflow and need a new baseline.

**[Certain]** v0.3 incorporates the working title, career choices, Cairo, fictional airline identities, mandatory event rules, optional contracts and the seven-day regional calendar. v0.2 and the December 17 sources remain historical references.

| Earlier draft | Current direction |
| --- | --- |
| Construction between shifts | Commission between days, progress during simulated hours |
| Wind enforces one active direction | Wind influences automatic assignment and timing. Player may override. |
| Occupied runway can automatically cause a crash | Predict and check physical contact. Closed runway remains unavailable. |
| Some aircraft cannot use short runways | Any aircraft can use every operational runway. |
| One eight-shift slice, competing campaign sizes | Smaller staged tests, geographic campaign and persistent endless mode |
| Crash always ends the shift | Historical baseline retained for comparison. Recovery policy awaits approval. |
| Android and Windows assumed | Windows PC first. Later mobile commitment under review. Preserve shared simulation and adaptable controls. |
| Fictional airports, city-neutral examples | Real airport names and adapted layouts. Cairo is the first development map. |
| One-day forecast and optional event demand | Seven rolling weekdays. External demand is mandatory. Commercial contracts remain optional. |

**Source drafts** — game-ideas-2026-12-17-airport.md, game-ideas-2026-12-17-airport-gdd.md and game-ideas-2026-12-23-airport-gdd-v0.2.md.
