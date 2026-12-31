> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. This document is a historical reference.

# World of Runways | Art Bible v1.0

**30 December 2026 · Airport Director · Visual direction and review guide**

[Certain] All 11 active direction topics are settled. The [visual decisions](VISUAL-DECISIONS-v0.1.md) record owner choices. The [technical decisions](TECHNICAL-DECISIONS-v0.1.md) govern runtime behavior. This edition consolidates both where they meet on screen. It grants no approval for production, purchases, implementation or the shared PRD.

[Certain] **How to read this guide.** [Certain] identifies a recorded decision or verified project fact. [Likely] identifies a recommendation, example or untested check. Labels apply to the table or list immediately below them. Later owner decisions supersede earlier proposals.

[Camera and references](#1-camera-and-references) · [Destinations](#2-destinations) · [Airports](#3-airports) · [Fleet](#4-fleet) · [People and motion](#5-people-and-motion) · [Interface](#6-interface) · [Inventory](#7-inventory) · [Pipeline](#8-pipeline) · [Review](#9-review) · [Open work](#10-open-work)

## 1. Camera and references

[Certain] **Cinematic miniature realism.** At 1x, the player should be able to follow aircraft across a busy airport. At 2x, the same airport reveals workers, equipment and local character. Keep the camera directly overhead and orthographic throughout. Preserve the wider Cairo 05 framing and apparent aircraft size. Buildings show their roofs. Keep aircraft, cars and service vehicles in proportion to each other while compressing travel distances.

[Certain] **Read the six Cairo images as three pairs.** Follow the written [visual direction](VISUAL-DIRECTION-v1.0.md) where images disagree. These QHD concepts were upscaled. Their interface, vehicle sizes and pitch markings vary. They establish visual intent and cannot demonstrate in-engine performance.

| Condition | Composition and light | Material reference | What to preserve |
|---|---|---|---|
| Day | [06 · City v2](Previews/Cairo-06/06-City-v2-Cinematic-miniature-2560x1440.png) | [07 · Dry surfaces](Previews/Cairo-06/07-City-v2-Photorealistic-2560x1440.png) | Varied blocks and courtyards, asphalt aggregate and irregular desert texture |
| Clear night | [08 · Light hierarchy](Previews/Cairo-06/08-City-v2-Night-Cinematic-2560x1440.png) | [09 · Restraint](Previews/Cairo-06/09-City-v2-Night-Photorealistic-2560x1440.png) | Legible taxi routes and restrained terminal and street lighting |
| Daytime rain | [10 · Visibility](Previews/Cairo-06/10-City-v2-Rain-Cinematic-2560x1440.png) | [11 · Wet pavement](Previews/Cairo-06/11-City-v2-Rain-Photorealistic-2560x1440.png) | Darkened surfaces and broken reflections that preserve markings and alerts |

![Cairo daylight reference showing the vertical camera and city blocks](Previews/Cairo-06/06-City-v2-Cinematic-miniature-2560x1440.png)

[Certain] **Cairo corrections.** Avoid the angled City v1 view and repeating wave-shaped streets. Give the five-a-side pitch straight parallel boundaries, symmetrical markings and a circular center. Preserve the [editable Cairo 05 source](Art/Blender/Cairo-05.blend). The [engine comparison](Trials/Cairo-01/Unreal-Departure-01/SunCheck01/Compare.html) documents a separate trial.

## 2. Destinations

[Certain] **8.3–8.5 · Architecture, environments and layouts.** The roster contains 16 destinations. Cairo comes first in development. Keep recognizable airport characteristics and simplify infrastructure for play. Give each airport an original terminal and tower. Combine regional city buildings with distinctive hotels, stadiums and landmarks. Use regional terrain, semi-realistic vegetation, water, subtle movement and occasional local wildlife.

[Certain] The first two columns identify approved destinations and [home airlines](AIRLINE-NAMES-v0.1.md). [Likely] The last column proposes one visual cue to test from overhead using the [existing city kits](ASSET-INVENTORY-v0.2.md). It creates no additional asset commitments.

| Destination | Home carrier | Proposed cue at 1x |
|---|---|---|
| CT01 Cairo | LV01 Horus Airways | Flat roofs, palm courtyards and the neighborhood pitch |
| CT02 Azores | LV03 Azulejo Skies | Compact terminal between volcanic slopes and open sea |
| CT03 Barcelona | LV06 Saffron Arc Airlines | Coastal hotel blocks and coach bays |
| CT04 Tromsø | LV07 Fjordlight Air | Pitched roofs bordering a winter apron |
| CT05 Innsbruck | LV15 Alpine Waltz Air | A compact apron framed by a narrowing valley |
| CT06 Singapore | LV16 Orchid Straits Airways | Long concourses and tropical canopy |
| CT07 Hong Kong | LV17 Lantern Wake Airways | Reclaimed waterfront, ramps and dense towers |
| CT08 London | LV13 Heather Crown Airways | Brick terraces and long piers in wet weather |
| CT09 Miami | LV14 Sequoia Crest Airways | Sunlit palm-lined hotel roads |
| CT10 Dubai | LV18 Dune Airways | Broad aprons and long shaded terminal roofs |
| CT11 Tokyo | LV19 Momiji Arc Air | Elevated roads threading through compact blocks |
| CT12 Rio de Janeiro | LV20 Arara Wing Airlines | Green slopes meeting the water |
| CT13 Nice | LV21 Mistral Bloom Airways | Coastal business apron and transfer zone |
| CT14 Auckland | LV22 Kauri Dawn Airways | Harbor slopes and covered coach bays |
| CT15 New York | LV14 Sequoia Crest Airways | Dense elevated access roads and taxi ranks |
| CT16 Riyadh | LV23 Najd Crest Airways | Geometric shade structures around a desert hub |

[Certain] **1.1–1.6 · Growth.** The city manages individual projects. Permanent development requires both a relevant completed airport upgrade and sustained demand. A single event surge is insufficient. Show an empty plot progressing through active construction and an unfinished structure to completion. Ambient stories leave operations unchanged.

[Likely] Test landmark visibility before commissioning unique geometry. For example, check how much open water the Azores layout shows at 1x before committing to a whale, excursion boat or wake effects.

## 3. Airports

[Certain] **6.1–6.4 · What varies by location**

| Scope | Direction |
|---|---|
| Bespoke | Terminal footprint, roofs, concourses, entrances, architectural treatments, landscaping, local details and control tower. Borrow real features selectively. |
| Regional | Reuse modular hangars, rescue stations, garages, freight buildings, depots, parking and utilities. Adapt roofs, materials, signage and planting. |
| Shared | Jet bridges, baggage and service equipment, runway lighting, taxiway markings, safety barriers and fencing. |

[Certain] **6.5–6.8 and 8.6 · Materials and upgrades.** Use believable finishes, subtle imperfections and controlled reflections. Preserve photographic detail in asphalt, sand and concrete. Pavement wear is cosmetic. Rubber accumulates with use. Airport projects progress through visible stages with animated equipment.

| Completed work | Result |
|---|---|
| Full or partial resurfacing | Clear wear across the resurfaced area only |
| Extension or widening | Add fresh pavement beside the worn original |
| Repainting | Renew the paint while retaining underlying wear |
| Lighting or signage | Preserve pavement condition |

[Certain] **8.7 · Light and weather.** Use authentic aviation light patterns with cinematic restraint. Show gradual daylight transitions, moving shadows and changing weather. Vary day length, vegetation, snow accumulation and atmospheric conditions by destination and season. Keep aircraft, markings, wind and operational alerts readable.

## 4. Fleet

[Certain] **2.1, 3–5 and 8.1 · Identity.** The [24 aircraft](AIRCRAFT-ASSETS-v0.1.md) span six fictional, geographically neutral manufacturers. Manufacturer names remain provisional. Use original designs with realistic proportions and distinct overhead silhouettes. Airlines carry regional identity. Avoid real logos and copied liveries.

[Certain] The **28 airlines** comprise 15 home carriers and 13 specialists. Miami and New York share LV14. Home carriers cover long-haul visits. Use three low-cost carriers and two each for regional, premium, charter, cargo/express and private aviation. Combine service-inspired and independent fictional names.

[Certain] Give each airline its own character. Home carriers draw on local culture. Premium and private operators use restraint, budget carriers use bolder branding and cargo carriers use industrial graphics. Individual designs remain open.

[Likely] Compare wings, tails and engine placement in neutral paint before judging airline markings. Test recognition without text or color alone. Define compatible airline and aircraft pairings before authoring liveries. Carry forward the open emblem review for Horus Airways.

## 5. People and motion

[Certain] **7.1–7.7, 8.2 and 8.8 · Activity at the airport**

| Subject | Approved direction |
|---|---|
| Ground fleet | Mix airport, airline and contractor branding. Give frequently seen vehicles multiple designs. Start specialized equipment with one model per type. |
| Servicing | Show working equipment, staff, individual bags and passenger handling. |
| People | Use stylized realism, believable proportions and recognizable uniforms. Reuse clothing with regional, contractor and airline variations. |
| Passenger groups | Vary appearance by destination, season and events. Show families, tours, supporters and crews moving together. |
| Civilian traffic | Vary fleet mix, paint and branding regionally. Include signature vehicles where useful. No per-city quota. |
| Rescue and construction | Share models. Vary emergency colors, markings and construction contractor branding. |
| Background | Keep activity continuous and subtle. Preserve the prominence of aircraft and alerts. |

[Likely] At 1x, prioritize the recognizable action of a tug coupling or a belt loader rising. At 2x, check handoffs between workers, luggage and equipment. Test both views before deciding which details to simplify.

## 6. Interface

[Certain] **8.9–8.10 · Presentation.** Keep a crisp management HUD separate from the world. Use compact persistent information, contextual controls and clean floating indicators. Preserve wind and communicate flight status through more than color. Combine cinematic destination artwork with modern management screens for city selection, menus and events. Exact screen layouts remain open.

[Certain] **2.2–2.8 · Operational cues**

| State | Display rule |
|---|---|
| Inbound | Show assigned runway number alone until touchdown. |
| Outbound from terminal | Show runway number and takeoff icon. Begin fading at liftoff. |
| Routine occupancy | Let players judge by observing aircraft. A badge never certifies clearance. |
| Predicted collision | After clearance, identify both affected aircraft only within the warning range. Adjust range to closing speed within configurable bounds. No preview or automatic intervention. |
| Difficulty | Easy warns early, Normal at standard timing and Hard late while correction is possible. Expert hides predictive cues. Keep intentions, mayday and closure alerts visible. |

[Certain] The 8/5/2-second warning leads are trial values measured against the last effective corrective action. Final timings, distance bounds, warning styling and fade duration remain open.

## 7. Inventory

[Certain] The [master register v0.2](ASSET-INVENTORY-v0.2.md) tracks planning entries. A city kit, an animation and a vehicle each occupy one row. The table reproduces its proposed first-use allocation. P is the traffic prototype after the separate owner-led Iteration 01. S is the Cairo vertical slice. A and B are alpha and beta. R is release polish. X is optional expansion.

| Workstream | P | S | A | B | R | Through release | X |
|---|---:|---:|---:|---:|---:|---:|---:|
| Aircraft and airline art | 3 | 4 | 10 | 27 | 11 | 55 | 2 |
| Vehicles, people and motion | 0 | 24 | 20 | 22 | 1 | 67 | 0 |
| Buildings and airfield | 9 | 15 | 25 | 31 | 2 | 82 | 0 |
| Maps and terrain | 2 | 2 | 7 | 18 | 0 | 29 | 0 |
| Godot effects and interface | 4 | 6 | 5 | 5 | 0 | 20 | 0 |
| **Register total** | **18** | **51** | **67** | **103** | **14** | **253** | **2** |

[Certain] **Read these corrections alongside the register.** The 253 rows cannot establish a final file count, schedule or completion percentage.

| Register | Current interpretation |
|---|---|
| LV01–LV23 | The roster now has 28 airlines. Specialist IDs and names remain open. The standalone LV09 long-haul role is superseded. |
| OP01 | One control tower entry covers 16 distinct designs. |
| LK01–LK16 and TM01–TM12 | Local kits already include terminal work. Terminal functions can recur across bespoke designs. |
| GS, RD, WK and PE | Vehicle variants, uniform combinations and group animations have no approved final counts. |

[Likely] Track each reusable base once. Link its local variants, paint, animation and export revisions to that base. Keep the requested airport, first-use phase and review status separate. This exposes reuse without counting every combination as a new model.

## 8. Pipeline

[Certain] **Working baseline.** Preserve raw sources and frozen comparison files. Blender owns editable aircraft and modular building masters. Use GLB for interchange. Meshy can support selected service vehicle drafts. Other specialist tools remain trials. Godot with GDScript is the settled runtime. The owner operates Godot in the technical session.

[Certain] **Material contract.** Follow the [asset specification](ASSET-SPECIFICATION-v0.2.md) for named material roles. Use Livery_Primary, Livery_Secondary, Livery_Logo, Fuselage, Cockpit_Glass, Engine_Metal, Wing_Surface and Landing_Gear as applicable. Resolve roles by name on import. If a role is ambiguous or missing, preserve the source appearance and report it. Avoid fixed slot indices.

[Likely] **Proposed handoff for an approved batch**

1. **Brief.** Record ID, purpose, visible zoom, reusable parent, dependencies and approved scope. Check the [source inventory](Art/Inventory-v1.1.csv) for provenance and prior trials.
2. **Master.** Work in a versioned copy. Measure in meters against a one-meter reference. Record length, width, height, axes, contact points and pivot. Never scale from a compressed runway.
3. **Export.** Retain independent maps, masks and editable sources. Record mesh and material roles, UV sets, color spaces and mask channels. Reimport the GLB and check dimensions, orientation and contacts.
4. **Joint trial.** Pair AC01 with tug GS01, gate TM02 and stand AF03 on CT01. Check nose gear alignment, bridge reach, ground height and service lane clearance. Keep this separate from Iteration 01.
5. **Review.** Attach source, rights status, tool cost, revision, export path, previews, test results and owner decision. Track draft, integrated trial and explicit acceptance separately.

## 9. Review

[Certain] **8.11 · Scalable quality.** Offer selectable presets for background detail, shadows, reflections and effects. The four suggested tiers, individual settings and release frame-rate target remain open. The technical plan calls for measurement on an undocked Legion Go 2. A 60 FPS miss alone does not block the early gameplay prototype.

[Likely] **Proposed acceptance checklist · untested.** Replay the same Cairo traffic at 1x and 2x in daylight, clear night and daytime rain. Compare a reduced and a higher quality configuration. This gives 12 comparable views. Keep the camera position, traffic events and scene revision fixed within each comparison.

| Check | Pass condition |
|---|---|
| Scale | Compare projected car length with jet pixels × car meters ÷ jet meters. Allow one pixel of rounding. Check both zooms. |
| Aircraft | At 1x identify the arrival and waiting departure, trace the taxi route and locate the hold point. Repeat with a red livery at night in rain as an extra stress test. |
| Lighting | Terminal lights, wet reflections and moving shadows leave runway edges, aircraft and critical symbols legible. |
| Material isolation | Recolor one jet while a second keeps its paint. Reorder slots in a working copy and reimport. Glass, gear and markings remain correct. |
| Badges | Arrival number disappears at touchdown. Outbound fade begins at liftoff. Neither implies an empty runway. |
| Warnings | Check safe sharing, distant traffic and an eligible conflict. Identify both aircraft without color alone. On Expert, verify only predictive cues disappear. |
| Construction and aging | Compare before and after a partial repair. The repaired area is clean, adjacent rubber remains and lighting changes leave wear intact. |
| Activity | At 1x identify a service action without losing the active flight. At 2x inspect hands, wheels, baggage, connections and visible clipping. |
| Quality | Repeat the same events at both settings. Confirm that essential information survives reduced effects. Record frame times and alert display delay separately. |
| Identity | Compare unlabeled airport views once a second map exists. Identify the location through layout, terrain and roofs. |

[Likely] Record each result as **pass**, **fail** or **untested** with scene revision, asset IDs, device, resolution, zoom, weather, preset, screenshot and observed issue. A passed technical check still requires owner acceptance for final art.

## 10. Open work

[Certain] **Two reviews remain parked.**

- [Aircraft Review 01](Art/Aircraft/Review-01/Review.html) contains 12 exploratory studies. No design has been selected. Section 5.10 supersedes the earlier shortlist. The [fleet tracker](Art/Aircraft/Review-01/Fleet.csv) lists 24 pending Blender masters and exports.
- Specialist naming remains at section 5.8. The 13 roles and mixed naming direction are settled. Individual names, ID assignments and artwork remain open.

[Likely] When aircraft review resumes, check AC12 body width against length and AC02 cockpit, nacelles and propeller projection at a shared scale. Recheck AC01 and AC08 the same way. Preserve the original images.

[Certain] Individual models, airport layouts, artwork, performance budgets and the first playable still require their own decisions. This guide records direction and proposed verification. No production batch has been started by this consolidation.

