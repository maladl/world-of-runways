> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. This document is a historical reference. Its resume instructions are superseded.

# World of Runways | Visual decisions v0.1

28 December 2026 | Art session | Owner review open

## Owner decisions

[Certain] [Visual lock](VISUAL-DIRECTION-v1.0.md) governs. Keep cinematic miniature realism, a vertical orthographic view, Cairo-05 framing, 1x to 2x zoom, realistic movable proportions, compressed travel distances and City v2. Keep wind and redundant status cues. Use [semantic aircraft materials](ASSET-SPECIFICATION-v0.2.md). No new priority or PRD approval yet.

## Evidence and reference map

[Certain] Inspected all six [corrected frames](Trials/Cairo-01/Unreal-Departure-01/SunCheck01/Compare.html) and the six original [City v2 references](Previews/Cairo-06/) at reduced viewing size. This supports a composition review only. No native pixel, motion or 2x pass yet.

| Condition | Target | Observation |
| --- | --- | --- |
| Day | 06 composition, 07 ground | [Certain] In both captures the road above 05 borders open ground. In 06 and 07 tightly packed roofs, courtyards and the pitch meet that road. The prototype apron also lacks parked traffic and service clusters. |
| Golden hour | Check against daylight for continuity | [Certain] Shadows differ between engines. No dedicated approved sunset image. |
| Night | 08 hierarchy, 09 restraint | [Likely] The bright terminal draws attention away from NL204. The dim taxi route is harder to follow than in 08. |
| Day rain | 10 visibility, 11 broken reflections | [Certain] No matched wet frame in the corrected set. |

## Proposal V01 | Pending

[Likely] The largest 1x gap is the missing city edge. Prioritize one irregular neighborhood along the road above 05 for the first art study. Vary roof mass, courtyard gaps and planting. Keep the approach clear. Judge the area as a group before detailing individual roofs. Keep the traffic prototype playable with placeholders. If the goal is testing a player's first decision, prioritize aircraft and route visibility first.

## Proposed checks | Untested

- [ ] [Likely] At 1x, locate the inbound jet, distinguish the waiting departure and trace the hold point in day, golden hour, night and rain. Keep nearby streets quieter than flight cues. Test a red livery beside a warning with a distinct symbol and text.
- [ ] [Likely] At 2x, inspect slab seams, localized runway wear, irregular sand, straight pitch lines and circular center. Check that vehicle scale follows measured jet length. Avoid repeating highlights or reflections that obscure markings.
- [ ] [Likely] At both zooms follow a moving jet past a busy stand. Keep hazards above selected flight and route details, with wind and fuel visible. Check cancel and offscreen threat cues. Reduce decorative activity at closed stands.

## Shared dependencies

[Likely] Use the comparison width of 740.11 m at 1x pending framing confirmation. Hold width across aspect ratios for review. Compare 2560 x 1440 high and 1920 x 1200 medium. Reduce decorative cars, shadow detail and reflections first. Preserve weather consequences, active traffic and warnings. See [draft PRD](world-of-runways-prd-v0.4.md) and [GDD](world-of-runways-gdd-v0.4.md).

[Guessing] Start with up to four airborne arrivals, two stands and one departure. Explore 10 to 20 visible aircraft separately. Fifty simulated aircraft is a stress case. Screen targets, counts and quality settings await technical alignment.

## Next owner question

Should the first art study focus on the neighborhood above 05 or on following NL204 from approach to apron?
## Review sequence update | Supersedes the question above

[Certain] Owner requested all three topics individually, with the asset pipeline first. Proposed order after pipeline review is environment and atmosphere, aircraft and operations, then materials and lighting.

[Likely] Use existing assets or modular Blender models by default. Use Meshy selectively for service vehicle drafts and assess cleanup at gameplay size. Keep editable Blender masters, independent textures and masks, versioned GLB exports and a manifest. Check reimport, scale, semantic materials and readability at both zooms. Keep dynamic effects and UI in engine. Trial specialist tools only for specific gaps.

[Certain] [Trial evidence](PROJECT-STATUS-v1.2.md) shows useful truck textures, inconsistent building forms and no measured time advantage. [Comparison measurements](ENGINE-LAB-HANDOFF-v0.2.md) give a 131 px jet and 16 px car at QHD 1x.

[Likely] Next question for owner review is whether to adopt Blender as master with selective Meshy use. Production workflow, extra tools and spending remain unapproved.

## Correction | Carry forward the December 26 verdict

[Certain] The previous pipeline question is withdrawn. The owner asked to save the [trial verdict](PROJECT-STATUS-v1.2.md) for resumption. Use the category-specific workflow as the working baseline. Meshy can draft service vehicles where it handles substantial work. Blender owns final editable assets, aircraft refinement and modular buildings. Preserve usable maps and export GLB. Specialist tools remain trials. Renewal and production sign-off remain separate.

[Certain] Resume with environment and atmosphere. No new pipeline vote needed.

## 1.1 | City personality and event reactions

[Certain] Owner rejects static surroundings, wants a distinctive personality per city and favors occasional triggered activity to limit PC load. Exact behavior is open.

[Certain] The v0.4 drafts link the football final to charter demand and allow decorative traffic to scale down independently of gameplay.

[Likely] Give each airport a local daily rhythm. Let scheduled events temporarily change visible behavior. For Cairo, replace some ordinary cars with coaches arriving in groups, briefly queue them at the terminal and release them in waves. Use a fixed vehicle budget and stagger activation. The event schedule drives both charter demand and scenery. Decorative queues never delay flights or change warnings.

[Likely] Verify peak frame times at event start, peak and end on both quality presets. Compare identical airport outcomes and check aircraft tracking at 1x and 2x. No performance result yet.

Open question � Should the first example feature a short coach queue at the terminal or keep event traffic on perimeter roads?

### 1.1a | Background stories approved

[Certain] Owner approved occasional local stories that require no player action and have no effect on airport operations. The specific stories and their frequency remain open. Keep these separate from scheduled events that affect flights.

[Likely] For Cairo, use the existing five-a-side pitch as the first example. Let a group gather after school, play briefly, then leave. Check that the activity stays secondary to aircraft at both zooms and can be reduced on lower settings.

Next question � Which everyday detail should give Cairo its personality first?

## 1.2 | Airport identity approved

[Certain] Owner chose C. Retain recognizable local features where useful and adapt geography freely. Each airport should feel distinct. Exact geographic accuracy is optional.

[Likely] Compare unlabeled 1x daylight views. Look for differences in terrain, street layout and roof shapes even when decorative activity is reduced. At 2x, check for local details and everyday life.

Next question � What should stand out first in Cairo at 1x?

## 1.3 | Evolving surroundings approved

[Certain] Owner chose C. As the airport grows, show increased local activity and lasting physical development nearby. Specific buildings, triggers, development stages and first-playable scope remain open.

[Likely] Let traffic respond to current demand. Use sustained passenger growth to trigger predefined changes on selected roadside plots. Keep temporary event surges from permanently transforming the neighborhood. Preserve local character and approach visibility at both zoom levels.

Next question � Should permanent changes follow sustained passenger growth, completed airport upgrades or a combination?

## 1.4 | Development triggers approved

[Certain] Owner chose C. A relevant completed airport upgrade unlocks nearby development. Sustained passenger demand must also justify it before the surroundings change permanently. A single event surge is insufficient.

[Likely] Keep growth automatic and show a brief explanation in the daily report. The passenger measure, threshold, observation period and milestone scope remain open. Flag these dependencies for the technical and gameplay reviews.

Next question � Should players only observe development or also influence which nearby projects appear?

## 1.5 | Indirect player influence approved

[Certain] Owner chose B. Airport decisions influence the type of nearby development. The city handles individual projects automatically. Keep both requirements from 1.4, a relevant completed upgrade and sustained passenger demand.

[Likely] International passenger growth could attract a hotel. Cargo warehouses are an illustrative case only. Whether freight volume can qualify as demand for cargo development remains open.

Next question � Should nearby construction appear in stages or reveal the finished building at a day change?

## 1.6 | Animated construction approved

[Certain] Owner chose C. Show nearby development progressing from an empty plot through a construction site and unfinished structure to a completed building. Include animated construction activity.

[Likely] Reuse construction assets and reserve moving cranes, vehicles and workers for prominent sites. At 1x check that the stage is recognizable without distracting from flights. At 2x check that motion fits the work underway. Scale decorative motion independently of progress. Animation budgets and delivery milestone remain open.

Next topic � Aircraft and airport operations. Start with airborne versus grounded aircraft in a vertical view.

## 2.1 | Aircraft and airline identity approved

[Certain] Owner approved fictional manufacturers and airlines, original aircraft designs and realistic aviation characteristics. Use real aircraft families as broad references. Avoid exact replicas, real logos and copied liveries. Example names remain unapproved. Commercial rights review stays open.

[Likely] For the vertical camera, test shadow separation plus an explicit approach or taxi cue. Check that flight state remains readable without color or visible shadows at 1x and 2x, including at night and on reduced quality.

Next question � Should every moving flight show a compact phase cue or should routine traffic use symbols with text on selection?

## 2.2 | Minimal runway labels under review

[Certain] Owner proposes showing the assigned runway on airborne arrivals until touchdown and adding a label to departures as they leave the terminal. Reference https://www.youtube.com/watch?v=HS3q0C6sQkg is pending visual verification.

[Likely] Test distinct arrival and departure glyphs next to the same runway number. Clear departure label at liftoff. Keep runway occupancy visible independently until clear. Detailed data on selection. No display modes approved.

### 2.2 | Reference checked from owner MP4 HS3q0C6sQkg

[Certain] At 00:08 the departure panel offers runway 23. At 00:10, 00:12 and 00:20 the departing traffic has no persistent number attached. At 02:49 the selected inbound has a small 23 below it. The badge remains at 02:50.5 and disappears by 02:51 while the aircraft is on the runway. A separate edge badge marks other inbound traffic.

[Likely] Keep the owner's departure badge as an intentional variation. Test 23 for inbound and a small takeoff icon beside 23 for outbound. Exact disappearance at liftoff is a proposal. Keep occupancy independent of badges. Pending owner review.

## Resume here | 28 December 2026 | Art session paused

[Certain] 2.2 owner decision � B is the default. Show the assigned runway number alone for an inbound aircraft until touchdown. For an outbound aircraft leaving the terminal, show the runway number with a small takeoff icon. C is a testing fallback only. It adds distinct badge colors and direction icons for both movements. No change to C has been made.

[Likely] Test B with an arrival and a taxiing departure assigned to the same runway end at 1x and 2x in daylight, darkness and rain. Check whether the player can distinguish them quickly without selecting either. If repeated confusion occurs, compare C on the same scene. Retain shape cues without color. Check that touchdown never implies the runway is clear. No test has run.

[Certain] Resume 29 December at 2.3, aircraft and airport operations. Keep environment decisions 1.1�1.6, fictional aircraft and airline identities 2.1, and badge style 2.2. The reference evidence is immediately above. Shared PRD and GDD remain under review. No implementation or asset generation authorized by this checkpoint.

Next question � When should the departure badge disappear, at liftoff or once the aircraft leaves the screen? Liftoff remains the proposal. Continue one question at a time. Later cover materials, lighting, weather, motion, HUD and final 1x and 2x checks.

## 2.3 | Departure badge fade approved | 29 December 2026

[Certain] Owner chose C for timing. Begin fading the departure badge at liftoff. Keep the badge design approved in 2.2 (B). Arrival numbers disappear at touchdown.

[Likely] Test a 1-2 second fade at both zoom levels with another aircraft approaching the same runway. Duration remains open. The fading badge must never imply runway clearance.

Next question - How should the player see that an open runway is occupied after touchdown?

## 2.4 | Runway occupancy | Owner preference, pending confirmation

[Certain] Owner leans toward A, relying on visible aircraft alone for routine occupancy. The goal is player responsibility and consequences. The GDD distinguishes shared use from predicted conflict and includes collision warnings in the proposed traffic trial.

[Likely] Keep routine occupancy unmarked. Test safe shared use and a predicted collision at 1x and 2x in daylight and night rain. Check that the last aircraft leaving the runway remains visible after its arrival number disappears. Keep closure status separate.

Next question - Use A for ordinary occupancy and retain a non-blocking warning for a predicted collision?

### 2.4 | Visual occupancy checks and collision warnings approved | 29 December 2026

[Certain] Owner chose A for routine occupancy. Players judge runway use by observing aircraft. When a collision is predicted, visually identify the aircraft involved. The warning leaves the decision and consequences with the player. Red highlighting is the owner's example. Exact appearance and timing remain open.

[Likely] Test a red outline and a small warning triangle on each involved aircraft. Keep the silhouette and livery visible. Compare safe shared use against a predicted collision at both zooms, including red liveries in night rain. Check that the pair can be identified without relying on color. Keep runway closure separate.

Next question - Should the warning appear while previewing a risky clearance or only after issuing it?

## 2.5 | Post-clearance collision warning range | 29 December 2026

[Certain] Owner chose B. Evaluate actual trajectories after clearance, with no preview warning. Highlight both aircraft only when a collision is predicted and they are within a configurable distance of each other. Suppress distant conflicts to avoid visual noise. No distance value agreed.

[Likely] Compare one fixed range with a range that increases with closing speed up to a configurable maximum. Check slow taxi, fast opposing traffic and safe shared use. Measure warning time before the last effective corrective action. Flag any case where the distance limit delays the first warning beyond that point. No tests run.

Open decisions include range values and who can configure them. Next question - Should the range be fixed or vary with closing speed up to a maximum?

## 2.6 | Dynamic warning distance approved | 29 December 2026

[Certain] Owner chose C. Adjust the warning distance with closing speed, bounded by configurable minimum and maximum distances. Retain 2.4 and 2.5. Routine occupancy remains unmarked. After clearance, highlight both aircraft only when their trajectories predict a collision and they are within range. No preview or automatic intervention.

[Guessing] Trial values only, pending agreement and testing. Start with 30 m minimum, 200 m maximum and a 5 second target window. The cap can shorten that window. Test slow taxi and fast opposing traffic against the last effective corrective action. No tests run.

## 2.7 | Difficulty-based collision warnings approved | 29 December 2026

[Certain] Owner approved Easy (early), Normal (standard), Hard (late while corrective action is still possible) and Expert (predictive collision warnings off). Difficulty controls warning timing. No separate player sensitivity setting. Easy through Hard retain the post-clearance, bounded dynamic range from 2.5 and 2.6. Expert suppresses predictive collision cues only. Aircraft intentions, mayday and closure alerts remain visible. Physical collision rules stay the same.

[Likely] At consolidation, qualify shared HUD and forecast criteria by preset. Replay identical conflicts at each difficulty and compare warning onset to the last effective corrective action. Verify Expert keeps operational information. No timing values tested or approved.

## Resume here | 2.8 | Warning timing

Next question - Should we measure the reaction window from warning onset to the last effective corrective action or to predicted impact?

Still open - Threshold values, exact warning appearance, departure fade duration, then remaining operations, materials, lighting, weather, motion, HUD and visual checks at 1x and 2x.

## 2.8 | Timing trial agreed | 29 December 2026

[Certain] Measure from warning onset to the last effective corrective action. Approved for testing only, Easy 8 seconds, Normal 5 seconds, Hard 2 seconds, Expert off. Untested. Defer prediction, range limits and tuning to gameplay review.

## Resume here | Art and assets | Supersedes earlier resume points

[Certain] Owner redirected discussion to assets. Preserve the category-specific pipeline. Park warning styling and departure fade for HUD review.
[Likely] Start with the aircraft asset. Compare refining the existing Cairo jet against a new fictional airframe at 1x and 2x. First question is which source to use for the first aircraft. No production approval.

## 3.1 | First aircraft direction approved | 29 December 2026

[Certain] Owner chose B. Design an original fictional aircraft from scratch, starting with concept art. No concept or production asset approved yet. Resume with the aircraft concept brief.
[Certain] [Gameplay handoff](ART-TO-TECH-2026-12-29.md) prepared for owner transfer. Technical session integration unverified.

## 3.2 | Manufacturer design language approved | 29 December 2026

[Certain] Owner chose B. Use realistic aviation with a distinctive design language for each fictional manufacturer. Keep the original concept-first approach from 3.1.
[Likely] Compare unpainted overhead silhouettes at 1x and 2x. Look for recognizable wing and tail shapes independent of airline liveries.
Next question 3.3 - Which aircraft class should anchor the first concept? A roughly 38 m narrow-body twinjet fits the Cairo scale reference. Class and dimensions remain proposals.

## 3.3 | Fleet and world inventory before aircraft selection | 29 December 2026

[Certain] Owner requested a full inventory and phase breakdown before choosing the first aircraft. [Draft inventory](ASSET-INVENTORY-v0.1.md) created for review. This supersedes the immediate class selection question. No counts, maps beyond the existing Cairo decision, airframes or phases approved.
[Likely] Review the proposed launch cities first, then fleet and special roles. The register separates shared models, variants and flight presets. Keep Iteration 01 independent of asset production.

## 3.4 | Launch scope and parallel asset planning | 29 December 2026

[Certain] Owner chose 10–12 cities at launch, including London for fog and rain and a sunny Florida location. Owner proposed separate aircraft, vehicle, building, terrain and owner-led Godot sessions with agreed pipelines. No sessions launched.
[Likely] [Inventory v0.2](ASSET-INVENTORY-v0.2.md) models 12 cities and proposes one owner per entry. Review Florida and remaining cities, then pipeline and handoff responsibilities. All candidate maps beyond confirmed scope, aircraft choices, personnel assignments and production phases remain open. No batch production approved.

## 3.5 | Miami selected for Florida
[Certain] Owner prefers Miami for its commercial appeal in the city menu. CT09 and LK09 retain their IDs. Use Miami as the city label. Airport selection and specific art details remain open.
[Likely] Explore sunny terminal roads, hotel facades and cargo aprons. Review the remaining city shortlist next.

## 3.6 | Mediterranean candidate pending
[Certain] Owner suggested a Monaco-inspired race event. See the end of ASSET-INVENTORY-v0.2.md. [Likely] Consider Nice for CT03. Heraklion remains the placeholder pending owner choice.

## 3.7 | Signature event proposals
[Certain] Dubai shopping festival and New Zealand rugby final requested for consideration. See ASSET-INVENTORY-v0.2.md for proposed reuse. Auckland and the city swap remain open. Nice is still pending.

## 3.8 | Event diversity review
[Certain] Owner permits up to 14 cities if needed and wants fewer repeated sports. Barcelona and sea life raised for review. [Likely] See the end of ASSET-INVENTORY-v0.2.md. Next decision is the CT02 slot. No substitutions approved.

## 3.9 | Azores selected | 30 December 2026
[Certain] Owner selected the Azores over Porto. CT02, LK02 and LV03 updated in ASSET-INVENTORY-v0.2.md. [Likely] Ponta Delgada and three conditional marine entries are proposals. Barcelona for CT03 remains under review. Preserve Heraklion until owner decision.

## 3.10 | Barcelona and Nice approved | 30 December 2026
[Certain] Barcelona replaces Heraklion (CT03, LK03, LV06). Nice is a separate destination (CT13, LK13). Both are in ASSET-INVENTORY-v0.2.md. [Likely] Distinguish summer turnover pressure from Riviera race weekend VIP parking. Beta assignments are provisional. Next decision is Auckland for New Zealand rugby in slot 14.

## 3.11 | Auckland confirmed | 30 December 2026
[Certain] Owner confirmed Auckland, New Zealand, as destination 14. CT14 and LK14 are recorded in ASSET-INVENTORY-v0.2.md. [Likely] Reuse the sports final for rugby. Beta timing, specific airport and event details remain proposals. Review outstanding city choices before locking the roster.

## 3.12 | Launch roster closed | 30 December 2026
[Certain] Owner approved New York as the final addition, retaining Innsbruck. The roster is closed at 15 destinations. CT15 and LK15 are in ASSET-INVENTORY-v0.2.md. [Likely] JFK, the summit scenario, career placement and beta timing remain proposals.

## 3.13 | Riyadh added and roster closed at 16 | 30 December 2026
[Certain] Owner added Riyadh inspired by WrestleMania. This supersedes 3.12. CT16 and LK16 recorded in ASSET-INVENTORY-v0.2.md. [Likely] Stage freight competing with fan charters distinguishes the show from a sports final. Details pending.

## 4.1 | Aircraft manufacturer scope | 30 December 2026
[Certain] Owner chose Option B, six fictional manufacturers and 22-26 planned models. Overhead similarity is a concern. See AIR in ASSET-INVENTORY-v0.2.md. No names, exact count or manufacturer mechanics approved.
[Likely] Prioritize differences between operational classes at 1x. Keep manufacturer identity in visual design and aircraft details. Decide whether aircraft within a class share the same operational rules.

## 4.2 | Aircraft roster draft and technical handoff | 30 December 2026
[Certain] Owner selected hybrid servicing and wants speed and turnaround differences across aircraft sizes. Leave model-specific tuning to the technical session. [Likely] Review [24-model proposal](AIRCRAFT-ASSETS-v0.1.md) before names or concepts. The proposed roster preserves all existing IDs. No model artwork approved.

## 4.3 | Aircraft roster approved | 30 December 2026
[Certain] Owner approved AC01 through AC24 across six fictional manufacturers. Special flight presets are separate. EX01 remains optional. Geometry reuse and phase estimates await validation. No artwork, generation or spending approved.
[Likely] Next art topic is the manufacturer identity brief before concept production.

## 4.4 | Manufacturer identity approved | 30 December 2026
[Certain] The six fictional aircraft manufacturers are geographically neutral. Distinguish them by engineering and design choices visible from above. Fictional airlines carry regional identity through branding and liveries. Manufacturer names remain open.

## 4.5 | Provisional manufacturer names | 30 December 2026
[Certain] Working names only: A = Aerivenn, B = Gravarden, C = Cirrenza, D = Silquenne, E = Ternborne, F = Atlastrum. Names may change. Keep maker codes and aircraft IDs stable.

## 5.1 | Home airline coverage approved | 30 December 2026
[Certain] Owner chose one fictional home airline per country. Miami and New York share LV14. The 16 maps have 15 home carriers. [Likely] Give the China carrier local Hong Kong motifs for CT07. Eight existing additional operator concepts are unapproved. Names, designs and specialist count remain open.

## 5.2 | Home airline naming approved | 30 December 2026
[Certain] Owner chose culturally inspired names for the 15 fictional home airlines. Earlier examples remain illustrative. [Likely] Look for a local reference that can also inspire a distinctive overhead livery. Review names and commercial use before committing to artwork.

## 5.3 | Airline naming study 01
[Likely] [First shortlist](AIRLINE-NAMES-v0.1.md) uses one proposal per country. No approval implied. Review before production.

## 5.4 | Home airline names approved | 30 December 2026
[Certain] Egypt is Lotus Airways and the UAE is Dune Airways. Owner retained the other 13 names. See AIRLINE-NAMES-v0.1.md for the LV01 similarity flag. Livery artwork remains open.

## 5.5 | Egyptian home airline renamed | 30 December 2026
[Certain] Horus Airways (حورس للطيران) replaces Lotus Airways for LV01, superseding only the Egyptian name in 5.4. The remaining 14 names are unchanged. Logo, paint and commercial clearance remain open.

## Resume here | Art and assets | Paused 30 December 2026 for 31 December

[Certain] Resume at 5.6, specialist airlines. Read START-HERE-v1.5.md for boundaries. The launch roster is closed at 16 destinations. AC01 through AC24 approved across six geographically neutral manufacturers with provisional names. All 15 culturally inspired home airline names approved. LV01 Horus Airways replaces Lotus Airways. LV18 Dune Airways. Miami and New York share LV14. Logo designs, liveries and commercial clearance are open. Check LV01 against the EgyptAir emblem before branding.

[Certain] [Master inventory](ASSET-INVENTORY-v0.2.md) currently includes eight provisional additional operators, LV02, LV04, LV05, LV08 through LV12. The later suggestion of nine for 24 total was never approved. [Home airline names](AIRLINE-NAMES-v0.1.md) and [aircraft brief](AIRCRAFT-ASSETS-v0.1.md) are the supporting records.

[Likely] First review whether eight roles cover the needed visual variety and what a ninth would add. Decide count and roles before naming or designing liveries. One question at a time. Keep simulation tuning with the technical session. No generation, implementation, agent launches or purchases authorized.

## 5.6 | Competing specialist airlines approved | 30 December 2026

[Certain] Owner chose B. Multiple operators can compete within the same specialty. The example included two cargo, three budget, two private aviation and two charter operators. The exact split and total remain open. Regional commuter, long-haul visitor and premium carrier were omitted from the example and remain under review.

## Resume here | 5.7 | Specialist roster

[Likely] Start with two cargo operators, one express parcel carrier and one heavy freight carrier. Decide whether both need distinct brands before naming or livery design.

## 5.7 | Specialist roster approved | 30 December 2026

[Certain] Owner accepted the proposed distribution as sufficiently diverse. The 28 airlines comprise 15 home carriers and 13 specialists. Three low-cost carriers and two each for regional commuter, premium, charter, cargo and express delivery combined, and private aviation. Home airlines cover long-haul visits. No separate long-haul specialist.

[Certain] This supersedes the provisional specialist counts and the standalone LV09 role in the inventory. ID allocation, individual names and artwork remain open.

## Resume here | 5.8 | Specialist naming

[Likely] Start with the naming direction for specialists. Consider internationally recognizable names inspired by each service, alongside the culturally inspired home airline names.

## 5.8 | Specialist naming direction approved | 30 December 2026

[Certain] Owner approved B and C together. Mix service-inspired names and independent fictional brands. Individual names and artwork remain open.

[Certain] Owner paused naming to consider an unattended asset generation trial. No generation or spending approved yet.

## 5.9 | Aircraft concept study authorized | 30 December 2026

[Certain] Owner authorized three built-in image concepts each for AC01, AC02, AC08 and AC12, six maker briefs, review materials and preparation for 24 aircraft. This supersedes the pause for this batch only. No purchases, Meshy, game implementation, final models or livery production. Approval of individual designs remains open.

## Resume here | Aircraft Review 01 ready | 30 December 2026

[Certain] [Review sheet](Art/Aircraft/Review-01/Review.html) contains twelve unapproved studies. [Decision status](DECISION-STATUS-2026-12-30.md) covers both sessions. The fleet tracker and prompts cover all 24 aircraft. No production model or game validation yet.

[Likely] Start with AC01-C and AC08-C. Check whether their tips remain distinct at small size. Review one aircraft at a time, then return to the 13 specialist names. No follow-on generation or production approved.

## 5.10 | Proportion review after owner concern

[Certain] Owner questioned AC12 and AC02. No rejection or new generation authorized. Earlier A picks were based on recognition. Approximate PNG widths at the median of 22%, 25% and 28% of nose-to-tail length as percentages of length are AC12 A/B/C 13.3/11.0/15.2 and AC02 A/B/C 13.1/11.5/14.9. Image edges estimated by red channel threshold 165. The equal frames do not demonstrate relative scale.

[Likely] Withdraw AC12-A and AC02-A as geometry recommendations. Check AC12 body and tail width, AC02 propeller projection and cockpit, then compare at a shared scale. Use the [Airbus A340-200 drawing](https://www.aircraft.airbus.com/sites/default/files/2025-12/AC_A340-200-300_20251201.pdf#page=41) and [ATR 42 sheet](https://www.atr-aircraft.com/wp-content/uploads/2020/07/Factsheets_-_ATR_42-600.pdf) as benchmarks only. This review supersedes the earlier shortlist in the snapshot.

## Resume here | Art paused after 5.10 | 30 December 2026

[Certain] Owner asked to pause after questioning AC12 and AC02 proportions. Preserve all 12 Review 01 images as exploratory work. No selection, rejection or further generation was approved. Section 5.10 supersedes the earlier shortlist. Specialist naming remains parked.

[Likely] Resume with AC12 body width relative to length, then AC02 cockpit, nacelles and propeller projection. Discuss dimensional targets and a shared-scale overhead comparison before new artwork or modeling. Recheck AC01 and AC08 using the same method.

## Resume here | Full art roadmap | 30 December 2026

[Certain] Owner deferred Aircraft Review 01 and requested the full art roadmap. Keep all twelve studies open. Preserve 5.7 and 5.8 for the 13 specialists. The inventory still needs reconciliation with the 28-airline decision.

[Likely] Next planning topic for owner review is the reusable airport kit. Start with how terminal architecture varies between cities. Plan AIR, VEH, BLD and MAP around one shared Cairo stand, with runtime checks in the separate owner-led Godot session. Production order and work assignments remain proposals.

## 6.1 | Bespoke terminal architecture approved | 30 December 2026

[Certain] Owner chose C. Each airport across the 16 destinations receives individually designed terminal architecture. Section 1.2 still allows adapted geography. This decision covers terminals only.

[Likely] Give each terminal a distinctive overhead footprint and roof design at 1x. Consider shared gate connections, jet bridges and service clearances. TM01 through TM12 describe functions. Track local variants separately when estimating production work.

Open question for 6.2 — How closely should each terminal follow its real airport counterpart?

## 6.2 | Original terminal architecture approved | 30 December 2026

[Certain] Owner approved original terminal designs with selective real-world inspiration. Keep design simple. Each airport can borrow distinctive features without reproducing a real terminal or layout. The city examples remain illustrative.

[Likely] Test airport recognition from an unlabeled overhead view at 1x. Next discuss which gate components can be shared while retaining a unique terminal silhouette.

## 6.3 | Bespoke architecture and shared equipment approved | 30 December 2026

[Certain] Owner approved unique terminal shapes and roofs, concourses and entrances, architectural material treatments, landscaping, local decorative features and a distinct control tower (OP01) for each of the 16 airports.

[Certain] Share jet bridges, baggage and ground service equipment, runway lighting, taxiway markings, safety barriers and fencing across airports. Color, age and design variants remain optional proposals.

Open for 6.4 - Decide how much to reuse support buildings such as maintenance hangars, rescue stations, service garages and freight terminals.

## 6.4 | Shared support buildings with regional variations approved | 30 December 2026

[Certain] Owner approved a shared modular library for airport support buildings, including hangars, rescue stations, fuel depots, garages, parking structures, freight terminals, weather stations and utility buildings. Reuse building geometry in multiple sizes and share equipment. Adapt roofs to climate, colors and materials to local architecture, signage to local language and airport identity, and planting and paving to the site. The bespoke terminals and control towers in 6.3 remain unchanged.

Open for 6.5 - Decide how runway, taxiway and apron surfaces should vary across airports.

## 6.5 | Visual aging approved | 30 December 2026

[Certain] Owner selected B. Runways, taxiways and aprons gradually show wear without gameplay consequences. Owner asked how runway enhancements affect tire rubber marks.

[Likely] Proposed rule pending owner confirmation. Clear rubber marks only where completed work renews or cleans pavement. New extensions start clean. Retain marks elsewhere, including during lighting or signage upgrades. Marks gradually return with use. This does not introduce a maintenance action.

## 6.6 | Local wear reset approved | 30 December 2026

[Certain] Owner approved resetting visual wear only where completed work physically renews pavement. Full resurfacing clears all rubber marks. Partial resurfacing clears only the renewed area. Extensions and widened edges start clean while existing pavement retains its wear. Lighting, signage and repainting leave underlying pavement wear intact. Rubber marks gradually return with use. Aging remains cosmetic.

## 6.7 | Airfield lighting approved | 30 December 2026

[Certain] Owner selected C, cinematic realism. Preserve authentic aviation lighting patterns while enhancing visibility and atmosphere for gameplay. Retain the approved Cairo-06 night direction with restrained illumination.

[Likely] At 1x, check that the player can spot aircraft and trace the taxi route to the hold point without terminal glare or reflections obscuring them. Repeat in rain.

## 6.8 | Progressive airport construction approved | 30 December 2026

[Certain] Owner selected B. Airport construction and expansion projects progress through several visible stages with animated equipment. This extends the approach in 1.6 to airport infrastructure.

[Likely] Reuse equipment across airports and tailor stages to each project. Show paving and fresh markings for runway extensions, cranes and unfinished structures for terminals. Exact stages and equipment assignments remain open.

## 7.1 | Mixed ground service branding approved | 30 December 2026

[Certain] Owner chose C. Ground service vehicles may carry airport, airline or fictional independent contractor branding.

[Likely] Use shared models with interchangeable liveries. Decide which vehicle types use each brand before producing artwork. Test recognition from overhead at 1x and 2x.

## 7.2 | Selective ground vehicle diversity approved | 30 December 2026

[Certain] Owner chose B. Use multiple physical models for frequently visible ground service vehicles and one model per specialized equipment type initially.

[Likely] Consider pushback tugs, baggage tractors, fuel trucks and passenger buses first. Specific variants and counts remain open. Prioritize differences visible from overhead at 1x.

## 7.3 | Detailed ground service animations approved | 30 December 2026

[Certain] Owner chose C. Show equipment performing its work, including visible workers, individual pieces of luggage, passengers and equipment handling where applicable.

[Likely] Test full detail at 2x and simplified activity at 1x. Zoom behavior and individual animation clips remain open.

## 7.4 | Stylized realism for people approved | 30 December 2026

[Certain] Owner chose B for workers and passengers. Use believable human proportions with slightly exaggerated features and recognizable uniforms for overhead readability.

[Likely] Test head and shoulder proportions, clothing and equipment at 1x and 2x before settling the level of detail.

## 7.5 | Selective uniform customization approved | 30 December 2026

[Certain] Owner chose B. Reuse clothing models across staff roles where appropriate, with airline, contractor and regional variations. Specific uniform designs and branding assignments remain open.

## 7.6 | Contextual passenger groups approved | 30 December 2026

[Certain] Owner chose C. Vary passenger appearance by destination, season and event. Show families, organized tours, sports supporters and traveling crews moving together. This is a visual decision. Simulation details remain open.

## 7.7 | Regional traffic with signature vehicles approved | 30 December 2026

[Certain] Owner chose C. Use a shared civilian fleet with regional colors, branding and distribution, plus recognizable destination-specific vehicles. No per-city quota or individual model list agreed. Owner raised concern about growing asset scope.

[Certain] Scope checkpoint. Inventory v0.2 has 253 through-release planning entries plus two optional expansion entries. The 23 airline rows predate the 28-airline decision. OP01 covers 16 tower designs. LK01 through LK16 already include local terminal work. Fleet.csv lists all 24 masters and exports as pending. The proposed traffic prototype has 18 first-use entries and is separate from Iteration 01.

[Likely] Pause additional variant decisions and prioritize the Cairo subset. Separate existing trials, reusable assets, local variants and animations before estimating effort. No change to approved scope or production authorization.

## 8.1 | Airline logos and liveries | Direction 1 of 11 approved | 30 December 2026

[Certain] Owner chose C. Give each airline its own visual personality. Use restrained premium branding, bold low-cost designs, cultural motifs for home carriers, industrial cargo identities and minimal private aviation branding. Individual artwork remains open.

[Likely] Test identification from overhead without reading names or relying on color alone.

Next topic 2 of 11 is emergency and construction vehicles using existing inventory entries. Aircraft review and specialist naming remain parked.

## 8.2 | Emergency and construction vehicles | Direction 2 of 11 approved | 30 December 2026

[Certain] Owner chose B. Reuse vehicle models across destinations. Vary emergency colors and markings by region and use contractor branding on construction equipment.

Next topic 3 of 11 is city buildings, hotels and stadiums.

## 8.3 | City buildings, hotels and stadiums | Direction 3 of 11 approved | 30 December 2026

[Certain] Owner chose C. Combine regional architectural families with distinctive hotels, stadiums and recognizable local landmarks. Individual landmarks remain open.

[Likely] Use existing building and local kits. Check visibility from the gameplay camera before committing to bespoke details.

Next topic 4 of 11 is terrain, vegetation and wildlife.

## 8.4 | Living environments | Direction 4 of 11 approved | 30 December 2026

[Certain] Owner chose C. Combine regional terrain, vegetation, water and seasonal appearance with subtle natural movement and occasional destination-specific wildlife. Individual sightings remain illustrative.

Next topic 5 of 11 is airport layout philosophy.

## 8.5 | Recognizable airport layouts | Direction 5 of 11 approved | 30 December 2026

[Certain] Owner chose B. Preserve the signature characteristics of each real airport while simplifying and rearranging infrastructure for gameplay. Retain original terminal architecture and compressed distances.

Next topic 6 of 11 is materials and surface detail.

## 8.6 | Materials and surface detail | Direction 6 of 11 approved | 30 December 2026

[Certain] Owner chose B. Use cinematic realism with believable materials, subtle imperfections, weathering and controlled reflections. Retain the pavement wear and renewal rules in 6.5 and 6.6.

Next topic 7 of 11 is lighting, seasons and weather.

## 8.7 | Dynamic lighting, seasons and weather | Direction 7 of 11 approved | 30 December 2026

[Certain] Owner chose C. Show gradual daylight transitions, moving shadows and changing weather. Vary daylight duration, vegetation, snow accumulation and atmospheric conditions by season and destination. Specific city examples remain illustrative.

Next topic 8 of 11 is environmental animations and visual effects.

## 8.8 | Environmental animations and visual effects | Direction 8 of 11 approved | 30 December 2026

[Certain] Owner chose B. Keep background activity continuous but subtle so aircraft and operational warnings remain easy to spot. Individual effects remain illustrative.

Next topic 9 of 11 is HUD and operational indicators.

## 8.9 | HUD and operational indicators | Direction 9 of 11 approved | 30 December 2026

[Certain] Owner chose B. Use a modern management HUD with compact persistent information, contextual controls and clean floating indicators. Preserve existing runway badge and warning decisions. Exact panel placement and styling remain open.

Next topic 10 of 11 is menus, city selection and event artwork.

## 8.10 | Menus, city selection and event artwork | Direction 10 of 11 approved | 30 December 2026

[Certain] Owner chose C. Combine cinematic destination artwork with modern management interfaces. Specific screen layouts, motion and individual illustrations remain proposals.

Next topic 11 of 11 is visual quality and performance standards.

## 8.11 | Scalable visual quality | Direction 11 of 11 approved | 30 December 2026

[Certain] Owner chose B. Use multiple selectable graphics presets to scale environmental detail, shadows, reflections and effects. The proposed Low, Medium, High and Ultra tiers and their individual settings remain open. No automatic adjustment or release frame rate was approved.

## Resume here | All 11 active art direction topics settled | 30 December 2026

[Certain] Sections 8.1 through 8.11 record the decisions. Aircraft Review 01 remains parked after 5.10. Naming the 13 specialist airlines remains parked after 5.8. This checkpoint grants no production or implementation approval.

[Likely] Next consolidate the visual reference map and acceptance checklist using existing Cairo references. Compare the same traffic at 1x and 2x in daylight, night and rain across quality levels. Check that aircraft, route markings, hold points and eligible alerts stay readable as decorative detail decreases. These checks remain untested.

## Resume here | Art Bible v1.0 consolidated | 30 December 2026

[Certain] Start with the [Art Bible v1.0](ART-BIBLE-v1.0.md). It consolidates approved visual direction, Cairo references, the inventory and later scope changes, pipeline guidance and proposed acceptance checks. The checklist remains untested. Aircraft Review 01 and specialist naming remain parked. No production approval is implied.

## Next session | Art Production Plan v0.1 | 30 December 2026

[Certain] Owner requested a fresh session for production planning. Start with [ART-RESUME.md](ART-RESUME.md). The [tech-lead review prompt](ART-BIBLE-TECH-REVIEW.md) is prepared for the owner to share. No review result is recorded at this checkpoint. Keep both parked topics deferred.

## 9.1 | Art production planning approved | 30 December 2026

[Certain] Owner selected A following independent technical review. Plan the entire intended game now. Independent planning may continue in parallel. Bulk production remains on hold until the shared Cairo compatibility trial succeeds, is reviewed and the owner separately authorizes production. Planning grants no trial execution approval. Iteration 01 remains independent. Art Bible v1.0 is the visual baseline. Pipeline and representative budgets remain unvalidated.

[Certain] The owner supplied verdict and AP01–12 supersede the earlier pending-review checkpoint. See [planning PRD](ART-PRODUCTION-PLAN-v0.1.md) and [trial draft](CAIRO-COMPATIBILITY-TRIAL-PRD-v0.1.md). Aircraft review and specialist naming remain parked after 5.10 and 5.8.


## 9.2 | First production aircraft | 30 December 2026

[Certain] Decision 9.2, option C with staged validation. AC01 is the first production-intent aircraft. Carry one evolving, versioned Blender master from measured blockout through joint fit and final candidate review. Plan for possible AC06, AC10 and AC11 reuse. Their production and reuse remain unapproved.

[Certain] Planning only. Keep Aircraft Review 01 parked after 5.10 until planning prerequisites are met and the owner resumes AC01 design review. Preserve all twelve studies. Specialist naming stays parked after 5.8. No selection, modeling, spending, trial execution or bulk production authorized. Decision 9.1 still applies.

## 9.3 | First ground vehicle | 30 December 2026

[Certain] Decision 9.3, option B. GS01 is the first production-intent ground vehicle. Plan one versioned pushback tug master with detailed geometry, working wheel pivots, aircraft coupling, reusable materials and branding support, and full animation preparation. Additional models and specific branding remain open. This approves planning only. Trial execution and bulk production remain on hold.

## 9.4 | Pushback tug designs | 30 December 2026

[Certain] Decision 9.4, option C. Plan both conventional and towbarless pushback tugs for the intended game. Start with production-intent GS01 and a detachable towbar in the Cairo compatibility trial. The towbarless tug is later work. Its ID, milestone, supported aircraft and gameplay implications remain open. Planning only. No trial execution or production authorization.

## 9.5 | Initial Cairo terminal | 30 December 2026

[Certain] Decision 9.5, option C. Plan the complete initial Cairo terminal building, including TM02 gate bays, for completion before joint compatibility testing. CT01 remains a limited site. No gate count, capacity, expansion layout or full airport build was approved. Planning only. Execution and bulk production remain on hold.

## 9.6 | Cairo terminal expansion | 30 December 2026

[Certain] Decision 9.6, option C. Cairo uses hybrid terminal expansion. Minor extensions blend into the existing building. Major expansions retain Cairo identity while introducing newer roof forms, materials and concourse treatments. This visual decision leaves capacity, costs, progression and expansion rules with the technical session. No production authorization.

## 9.7 | Terminal expansion across destinations | 30 December 2026

[Certain] Decision 9.7, option C. Across all 16 destinations, minor terminal additions blend into the existing design by default. Major expansions introduce newer architectural treatments while preserving local identity. Allow destination-specific exceptions. None selected here. Each airport retains bespoke architecture. Cairo follows 9.6 and its trial scope is unchanged.

## 9.8 | Animated Cairo jet bridge | 30 December 2026

[Certain] Decision 9.8, option C. Plan a fully animated reusable TM03 jet bridge for the Cairo trial. Include detailed geometry, materials, articulated components, extension, docking, disconnection and retraction. Bring the bridge portion of AN09 into the trial. Simulation retains authority over operational progress, timing and readiness. Planning only. No execution or bulk authorization.

## 9.9 | Animated pushback with ground crew | 30 December 2026

[Certain] Decision 9.9, option C. Include the full animated AN02 pushback sequence in the Cairo compatibility trial. Show GS01 approaching, animated ground personnel handling the detachable towbar and coordinating the operation, AC01 pushing back and turning, disconnection and withdrawal. The simulation owns progress, readiness and outcomes. Planning only. No execution or bulk authorization.

## 9.10 | Cairo compatibility trial scope closed | 30 December 2026

[Certain] Decision 9.10, option A. Close the Cairo compatibility trial scope at one measured AF03 stand on limited CT01. Include the complete initial Cairo terminal with TM02, production-intent AC01 and GS01, detachable towbar, crewed AN02 pushback, fully animated TM03, FX01 pavement, FX02 UV livery workflow and the one-metre reference. Retain all required fit, material and reimport checks.

[Certain] Baggage handling, passenger boarding and remaining turnaround activities stay in the intended game for later milestones. Iteration 01 remains independent. This closes scope only. The trial PRD and execution still require sign-off. Bulk production requires a successful reviewed trial and separate owner authorization.
