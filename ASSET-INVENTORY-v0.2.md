# World of Runways | Asset inventory v0.2

29 December 2026 · Planning draft · Supersedes [v0.1](ASSET-INVENTORY-v0.1.md) for scope review

[Certain] Owner closed the launch roster at **16 destinations** including Riyadh, New York and Innsbruck and requested London with fog and rain and a sunny Florida setting. Owner chose Miami for its appeal in the city selection menu. Use **Miami** as the city label. Cairo remains the first development map. Owner proposed four parallel art sessions and a separate owner-led Godot session. No production, tool spend or session launch authorized. Shared PRD and GDD remain unchanged.

[Certain] Auckland is confirmed as CT14 alongside Nice at CT13. New York is CT15. Riyadh is CT16. The roster is closed. [Likely] Ponta Delgada is the proposed setting for the Azores. Specific airports, career order, work assignments and phase allocations remain open.

## City coverage

Each CT package owns layout, terrain composition, placement plan, reserved growth plots, stand anchors and a weather brief. LK owns local architecture, split out from the v0.1 map count. Shared references describe the intended finished scene. Early layouts use proxies until dependencies arrive. Camera visibility determines which landmarks to build.

| Map | First layout | Scenario | Local kit and layout | Shared examples |
|---|---|---|---|---|
| CT01 Cairo | P | Heat and dust | Flat roofs, palm courtyards, pitch and coach queue | EN01, UR03, ST01, RD04, FX06 |
| CT02 Azores | A | Whale-watching season | Green volcanic coast, dark stone walls, compact terminal and an open sea view | EN06, BL01, TM02, EN13, MV01, FX14 |
| CT03 Barcelona | B | Peak summer tourism | Coastal terminal, hotel blocks and coach bays | EN06, HT02, RD04, TM08 |
| CT04 Tromsø | B | Snow and long nights | Sloped roofs and winter apron | GS15, GS16, OP10, AF12, EN09, FX11 |
| CT05 Innsbruck | B | Mountain wind | Valley terrain and compact apron | EN10, EN08, AF05 |
| CT06 Singapore | B | Tropical downpour | Canopy, long concourses and drains | EN11, AF09, FX13, TM05 |
| CT07 Hong Kong | B | Wet coastal approach | Dense towers, tight waterfront and ramps | EN12, UR08, UR09, BL11 |
| CT08 London | A | Fog and rain | Wet taxiway intersections, brick terraces and a dense terminal pier | FX09, FX07, AF06, TM09 |
| CT09 Miami, Florida | A | Bright sun and passing showers | Palm-lined terminal roads, airport hotels and cargo aprons | EN02, HT01, OP09, AF09 |
| CT10 Dubai | B | Desert glare | Broad aprons, shaded roads and long terminal roofs | EN01, TM10, UR08 |
| CT11 Tokyo | B | Rain at night | Elevated roads, rail corridors and compact blocks | UR08, BL12, FX05, FX07 |
| CT12 Rio de Janeiro | B | Sunny coastal haze | Hillside blocks, water edge and green slopes | EN06, EN07, BL02, EN11 |
| CT13 Nice | B | Riviera race weekend | Coastal apron, business aviation and VIP transfers | EN06, AC07, RD12, UI03 |
| CT14 Auckland | B | International rugby final | Green coastal slopes, harbor views and supporter coach bays | EN06, SP01, RD04, PE04, UI03, optional ST02 |
| CT15 New York | B | Proposed international summit | Coastal hub, diplomatic parking and dense road access | SP04, SP06, RD02, UI03 |
| CT16 Riyadh | B | Two-night wrestling spectacle | Desert hub, equipment staging and coach bays | AC10, SP03, RD04, RD11, UI03, optional ST03 |

## Responsibility and handoff

[Likely] Every ID below has a single proposed owner. Use those codes to filter the register. Counts include variants, maps, clips, roles and graphics. They do not measure equal effort. No files are certified ready by this plan.

| Session | Owns | First joint review after approval |
|---|---|---|
| AIR | Aircraft, specials, liveries, masks, aircraft motion | AC01 top silhouette, measured bounds, nose gear and service anchors |
| VEH | Road, service, rescue and construction vehicles, people and related clips | GS01 tug with matching hitch and clearance around AC01 |
| BLD | Terminal, airfield, infrastructure, buildings, local kits, paved materials | TM02 gate bay and AF03 stand footprint, jet bridge connection |
| MAP | Terrain, city layout, road placement, airport arrangement | CT01 site plan with one stand, ground level and service lane |
| GOD | Owner with Godot agent. Runtime logic, import, interaction, weather, effects and UI | Independently approved movement exercise first. Later test shared stand at 1x and 2x |

VEH owns character rigs and accessory motion as a provisional assignment. BLD supplies bridge pivots for VEH AN09. BLD makes road modules, MAP places them. AIR supplies airline artwork to GOD for UI06. AIR supplies special flight visuals, GOD owns operational behavior. MAP sets weather intent, GOD implements effects. No art session edits the live Godot project.

## Production proposal

1. Agree a shared reference scene before batch generation. Use meters, a 1 m reference, vertical orthographic camera, agreed forward/up and ground contact, named pivots, connection points, livery slots and export revision. Confirm axes with a GLB round trip. Use [asset specification](ASSET-SPECIFICATION-v0.2.md) and [visual decisions](VISUAL-DECISIONS-v0.1.md).
2. Review one aircraft, tug, stand and site together. Check alignment, access, scale and identification in daylight and darkness at both zooms. A 38 m aircraft is a scale example only. Repeat in rain before approving wet materials. Keep this independent of Iteration 01.
3. Give each session its own staging folder and manifest. Use ID, revision, source, rights, cost, dimensions, anchors, dependencies, preview, GLB or other export and review result. Keep Blender masters and generation experiments outside the runtime repository. No overwriting another session's work.
4. Track proposed → brief approved → draft → integrated trial → owner accepted. Return failures with the affected IDs. Owner acceptance is explicit. Agree triangle, texture and performance budgets from the first trial before scaling up. Expand each kit into individual file tasks before dispatch.
5. Use one planning editor for the shared register. Agents return changes in their own manifests. GOD integrates reviewed exports with the owner. Keep [technical decisions](TECHNICAL-DECISIONS-v0.1.md) separate.

## First-use phases

[Likely] P is the traffic prototype after the separate owner-led Iteration 01. S is the Cairo vertical slice. A tests new settings and reuse. B brings every proposed map into testing. R covers release polish and optional variants. X is optional expansion. A first-use slot can use a proxy. It is not a deadline for finished art.

| Session | P | S | A | B | R | X | Through release |
|---|---:|---:|---:|---:|---:|---:|---:|
| AIR | 3 | 4 | 10 | 27 | 11 | 2 | 55 |
| VEH | 0 | 24 | 20 | 22 | 1 | 0 | 67 |
| BLD | 9 | 15 | 25 | 31 | 2 | 0 | 82 |
| MAP | 2 | 2 | 7 | 18 | 0 | 0 | 29 |
| GOD | 4 | 6 | 5 | 5 | 0 | 0 | 20 |
| Total | 18 | 51 | 67 | 103 | 14 | 2 | 253 |

## Special aircraft

**Six special flight presets, zero additional release airframes.** Use the normal fleet and layer event data and graphics over it. Preserve the base model's footprint. Emergency diversions and low fuel can affect any compatible flight without a new model. Combat is out of scope.

| ID | Assignment | Distinguishing treatment |
|---|---|---|
| SP01 | Sports team or concert charter · AC01 | Charter paint plus event card. Reuse the same preset for a wave of arrivals. |
| SP02 | Medical transport · AC03 | Medical stripe and priority symbol. Test recognition at 1x. |
| SP03 | Celebrity · AC07 | Discreet executive paint, VIP marker on selection. |
| SP04 | Diplomatic delegation · AC09 | Fictional state markings and a spacing request where applicable. |
| SP05 | Relief flight · AC10 | Aid markings and cargo pallet props. Optional scenario. |
| SP06 | Head of state · AC12 | Ceremonial dorsal stripe. Share SP04 rules unless an approved scenario differs. |
| SP07 | Optional coordinated pair · EX01 | Use two instances of one original jet for a dedicated escort or display. For civil formations reuse AC04. No combat. |

If distinct jet escorts are required at launch, move EX01 and SP07 forward together. That would bring the approved 24-model fleet to 25 designs including variants. Flight status does not grant new automatic priority or spacing rules.


## Master register

[Likely] All entries proposed. The two optional escort entries stay together. Category IDs carry forward from v0.1. New CT08–12 and LK01–12 are provisional.


### AIR

[Certain] The six fictional aircraft manufacturers are geographically neutral. Distinguish them by engineering and design choices visible from above. Fictional airlines carry regional identity through branding and liveries. Working names only: A = Aerivenn, B = Gravarden, C = Cirrenza, D = Silquenne, E = Ternborne, F = Atlastrum. Names may change. Keep maker codes and aircraft IDs stable.

[Certain] Owner approved the [24-model aircraft roster](AIRCRAFT-ASSETS-v0.1.md) across six fictional manufacturers on 30 December 2026. Individual art and performance values remain open.

[Likely] Count paint and special flight presets separately. Keep EX01 in the expansion pool. Test AC01 and AC08 in the same neutral paint from directly above at 1x and 2x. Compare them with AC02 and AC12. Players should recognize operational classes at 1x. Manufacturer identification is optional. Use wings, engine placement, fuselage proportions and tailplane outline. If two variants look alike and behave alike, reuse geometry. If they look alike but demand different decisions, provide a clear state or class cue.

| ID | Phase | Deliverable |
|---|---|---|
| AC01 | P | Medium narrow-body twinjet (maker A, Base) |
| AC02 | S | Short regional turboprop (maker C, Base) |
| AC03 | A | Light business jet (maker D, Base) |
| AC04 | A | Single-engine trainer (maker E, Base) |
| AC05 | A | Regional jet (maker C, Base) |
| AC06 | A | Long narrow-body (maker A, Edit AC01) |
| AC07 | B | Large business jet (maker D, Base) |
| AC08 | B | Second narrow-body twinjet (maker B, Base) |
| AC09 | B | Long-range wide-body twin (maker F, Base) |
| AC10 | B | Medium freighter (maker A, Share AC01) |
| AC11 | B | Short narrow-body (maker A, Edit AC01) |
| AC12 | B | Heavy passenger jet (maker B, Base) |
| AC13 | R | Second regional jet (maker C, Base) |
| AC14 | R | Super-heavy passenger jet (maker A, Base) |
| AC15 | R | Heavy freighter (maker F, Share AC09) |
| AC16 | B | Long regional turboprop (maker C, Edit AC02) |
| AC17 | B | High-capacity regional jet (maker C, Edit AC05) |
| AC18 | R | Midsize business jet (maker D, Edit AC03) |
| AC19 | R | Extended narrow-body (maker B, Edit AC08) |
| AC20 | B | Midrange wide-body twin (maker B, Base) |
| AC21 | B | Island commuter twin (maker E, Base) |
| AC22 | B | Oversize freight carrier (maker F, Base) |
| AC23 | R | Island cargo feeder (maker E, Share AC21) |
| AC24 | R | Heavy nose-loading freighter (maker B, Edit AC12) |
| LV01 | S | Horus Airways (حورس للطيران) - Egypt home (CT01 Cairo) |
| LV02 | S | Visiting charter |
| LV03 | A | Azulejo Skies - Portugal home (CT02 Azores) |
| LV04 | A | Regional commuter |
| LV05 | A | Business aviation |
| LV06 | B | Saffron Arc Airlines - Spain home (CT03 Barcelona) |
| LV07 | B | Fjordlight Air - Norway home (CT04) |
| LV08 | B | Cargo operator |
| LV09 | B | Long-haul visitor |
| LV10 | R | Low-cost carrier |
| LV11 | R | Premium carrier |
| LV12 | R | Second charter |
| LV13 | A | Heather Crown Airways - United Kingdom home (CT08 London) |
| LV14 | A | Sequoia Crest Airways - United States home (CT09 Miami and CT15 New York) |
| LV15 | B | Alpine Waltz Air - Austria home (CT05 Innsbruck) |
| LV16 | B | Orchid Straits Airways - Singapore home (CT06) |
| LV17 | B | Lantern Wake Airways - China home (CT07 Hong Kong, proposed local motifs) |
| LV18 | B | Dune Airways - United Arab Emirates home (CT10 Dubai) |
| LV19 | B | Momiji Arc Air - Japan home (CT11 Tokyo) |
| LV20 | B | Arara Wing Airlines - Brazil home (CT12 Rio de Janeiro) |
| LV21 | B | Mistral Bloom Airways - France home (CT13 Nice) |
| LV22 | B | Kauri Dawn Airways - New Zealand home (CT14 Auckland) |
| LV23 | B | Najd Crest Airways - Saudi Arabia home (CT16 Riyadh) |
| SP01 | S | Team charter on AC01 |
| SP02 | A | Air ambulance on AC03 |
| SP03 | B | Celebrity flight on AC07 |
| SP04 | B | Government delegation on AC09 |
| SP05 | B | Relief cargo on AC10 |
| SP06 | R | Head of state on AC12 |
| SP07 | X | Escort or airshow pair on EX01 |
| EX01 | X | Original twin-tail display jet |
| FX02 | P | Aircraft material and livery masks |
| AN01 | P | Aircraft taxi roll rotation touchdown and gear |

### VEH

| ID | Phase | Deliverable |
|---|---|---|
| RD01 | S | Sedan |
| RD02 | S | Taxi from RD01 |
| RD03 | S | Minibus |
| RD04 | S | Charter coach |
| RD05 | A | Hatchback |
| RD06 | A | SUV |
| RD07 | A | Delivery van |
| RD08 | A | Box truck |
| RD09 | B | City bus |
| RD10 | B | Pickup |
| RD11 | B | Articulated freight truck |
| RD12 | R | Limousine from RD01 |
| GS01 | S | Pushback tug |
| GS02 | S | Baggage tractor |
| GS03 | S | Baggage cart |
| GS04 | S | Belt loader |
| GS05 | S | Fuel tanker |
| GS06 | A | Mobile stairs |
| GS07 | A | Passenger bus from RD04 |
| GS08 | A | Catering lift truck |
| GS09 | A | Ground power cart |
| GS10 | B | Cargo high loader |
| GS11 | B | Dolly train |
| GS12 | B | Water truck |
| GS13 | B | Waste service truck |
| GS14 | B | Follow-me car from RD06 |
| GS15 | B | Deicing truck |
| GS16 | B | Snowplow |
| ER01 | S | Airport fire engine |
| ER02 | S | Ambulance |
| ER03 | S | Recovery tow bar for GS01 |
| ER04 | A | Response SUV from RD06 |
| ER05 | B | Police car from RD01 |
| CW01 | S | Excavator |
| CW02 | S | Dump truck |
| CW03 | A | Mobile crane |
| CW04 | A | Concrete mixer |
| CW05 | B | Tower crane |
| CW06 | B | Road roller |
| WK01 | S | Marshaller |
| WK02 | S | Baggage handler |
| WK03 | S | Construction worker |
| WK04 | S | Firefighter |
| WK05 | A | Gate agent |
| WK06 | A | Ramp technician |
| WK07 | A | Paramedic |
| WK08 | A | Security officer |
| WK09 | B | Pilot |
| WK10 | B | Cabin crew |
| WK11 | B | Cleaner |
| WK12 | B | Fuel operator |
| PE01 | A | Passenger with luggage |
| PE02 | A | Commuter |
| PE03 | B | Pitch player |
| PE04 | B | Spectator |
| AN02 | S | Tug coupling and pushback |
| AN03 | S | Baggage and belt cycle |
| AN04 | S | Marshal signals |
| AN05 | S | Vehicle queue and release |
| AN06 | S | Work and dig |
| AN07 | S | Rescue and tow |
| AN08 | A | Walk idle and carry |
| AN09 | A | Stairs bridge and lift |
| AN11 | B | Pitch gathering play and dispersal |
| AN12 | B | Snow clearing and deicing |
| AN13 | B | Cargo transfer |
| MV01 | A | Whale-watching excursion boat with wake attachment, reusable on coastal maps |

### BLD

| ID | Phase | Deliverable |
|---|---|---|
| TM01 | P | Check-in hall shell |
| TM02 | P | Gate bay |
| TM03 | S | Jet bridge |
| TM04 | S | Entrance canopy |
| TM05 | A | Concourse link |
| TM06 | A | Arrivals hall |
| TM07 | A | Baggage hall |
| TM08 | A | Bus gate |
| TM09 | B | Pier end |
| TM10 | B | International hall |
| TM11 | B | Satellite hall |
| TM12 | B | Extension joint |
| OP01 | S | Control tower |
| OP02 | S | Radar |
| OP03 | S | Rescue station |
| OP04 | A | Weather station |
| OP05 | A | Maintenance hangar |
| OP06 | A | Fuel depot |
| OP07 | A | Service garage |
| OP08 | A | Parking deck |
| OP09 | B | Freight terminal |
| OP10 | B | Deicing depot |
| OP11 | B | General aviation hangar |
| OP12 | B | Utility substation |
| AF01 | P | Runway including thresholds and end numbers |
| AF02 | P | Taxiway straights curves and junctions |
| AF03 | P | Apron stands and overflow |
| AF04 | P | Holding lines arrows and signs |
| AF05 | P | Windsock |
| AF06 | S | Runway and taxi lights |
| AF07 | S | Work barriers and closure crosses |
| AF08 | A | Rapid exit |
| AF09 | A | Drains and culverts |
| AF10 | A | Perimeter fence and gate |
| AF11 | B | Approach light gantry |
| AF12 | B | Deicing pad |
| BL01 | S | Low-rise homes |
| BL02 | S | Apartment block |
| BL03 | S | Corner shops |
| BL04 | A | Office block |
| BL05 | A | Warehouse |
| BL06 | A | School |
| BL07 | A | Parking lot |
| BL08 | A | Workshop |
| BL09 | B | Hospital |
| BL10 | B | Shopping center |
| BL11 | B | Residential tower |
| BL12 | B | Transit station |
| HT01 | A | Airport business hotel |
| HT02 | B | Coastal resort |
| HT03 | R | Landmark luxury hotel |
| ST01 | S | Five-a-side pitch |
| ST02 | B | Football stadium bowl |
| ST03 | R | Multipurpose arena |
| UR01 | S | Roads junctions and sidewalks |
| UR02 | S | Street lamps |
| UR03 | S | Roof tanks vents and aerials |
| UR04 | S | Courtyard walls |
| UR05 | A | Bus stops and benches |
| UR06 | A | Parking and street signs |
| UR07 | A | Scaffolding foundations and unfinished floors |
| UR08 | B | Overpass and ramps |
| UR09 | B | Seawall and quay |
| UR10 | B | Utility poles |
| FX01 | P | Asphalt concrete seams and paint |
| AN10 | A | Building stage changes |
| LK01 | P | Cairo local terminal, roof and street details |
| LK02 | A | Azores island terminal, dark stone walls and coastal roof details |
| LK03 | B | Barcelona terminal, Mediterranean roof details and coach bays |
| LK04 | B | Tromsø local terminal, roof and street details |
| LK05 | B | Innsbruck local terminal, roof and street details |
| LK06 | B | Singapore local terminal, roof and street details |
| LK07 | B | Hong Kong local terminal, roof and street details |
| LK08 | A | London local terminal, roof and street details |
| LK09 | A | Miami, Florida terminal canopy, hotel facades and palm-lined street details |
| LK10 | B | Dubai local terminal, roof and street details |
| LK11 | B | Tokyo local terminal, roof and street details |
| LK12 | B | Rio de Janeiro local terminal, roof and street details |
| LK13 | B | Nice business terminal, Riviera facades and VIP pickup zone |
| LK14 | B | Auckland terminal frontage, covered coach bays and local waterfront details |
| LK15 | B | New York terminal frontage, taxi ranks and elevated access roads |
| LK16 | B | Riyadh terminal frontage, shaded pickups and event freight staging area |

### MAP

| ID | Phase | Deliverable |
|---|---|---|
| CT01 | P | Cairo |
| CT02 | A | Azores (Portugal), proposed Ponta Delgada |
| CT03 | B | Barcelona |
| CT04 | B | Tromsø |
| CT05 | B | Innsbruck |
| CT06 | B | Singapore |
| CT07 | B | Hong Kong |
| EN01 | P | Desert ground |
| EN02 | S | Palm cluster |
| EN03 | S | Dry shrubs |
| EN04 | A | Broadleaf trees |
| EN05 | A | Grass and hedges |
| EN06 | A | River or coastal water |
| EN07 | B | Rocky slope |
| EN08 | B | Conifers |
| EN09 | B | Snow banks |
| EN10 | B | Alpine backdrop |
| EN11 | B | Tropical canopy |
| EN12 | B | Reclaimed shoreline |
| EN13 | A | Humpback whale with surfacing and dive motion, optional ambient story |
| CT08 | A | London |
| CT09 | A | Miami, Florida |
| CT10 | B | Dubai |
| CT11 | B | Tokyo |
| CT12 | B | Rio de Janeiro |
| CT13 | B | Nice |
| CT14 | B | Auckland |
| CT15 | B | New York |
| CT16 | B | Riyadh |

### GOD

| ID | Phase | Deliverable |
|---|---|---|
| FX03 | P | Wind and route cues |
| FX04 | P | Incident and closure cues |
| FX05 | S | Night lighting |
| FX06 | S | Heat and dust |
| FX07 | S | Rain wetness and spray |
| FX08 | S | Construction dust and beacons |
| FX09 | A | Fog |
| FX10 | A | Emergency lights and foam |
| FX11 | B | Snow and ice |
| FX12 | B | Deicing spray |
| FX13 | B | Tropical downpour |
| UI01 | P | Selection routes and runway badges |
| UI02 | P | Warning pair fuel wind and closure symbols |
| UI03 | S | Calendar and event cards |
| UI04 | S | Construction and upgrade icons |
| UI05 | A | World map and airport markers |
| UI06 | A | Airline marks and contracts |
| UI07 | B | Weather and season icons |
| UI08 | B | Career offers and airport portraits |
| FX14 | A | Whale blow, surface ripples and boat wake effects |

## Reuse and scope controls

- AC01-AC24 propose 14 original bases, seven geometry edits and three shared-mesh configurations. Validate at both zoom levels. The six candidate gameplay profiles are trainer, private, commercial A/B, heavy and cargo. More silhouettes do not require more rules.
- Owner approved one fictional home airline per country. Use culturally inspired names for all 15 home airlines. All 15 [home airline names](AIRLINE-NAMES-v0.1.md) are approved. Liveries remain open. The 16 maps use 15 home identities. Eight other operator entries remain provisional, so 23 is a planning count only. Each includes a mark, palette and first compatible paint application. Additional airframe applications require separate fit checks. Special overlays belong to SP. No blanket airline-by-airframe matrix.
- Use shared worker geometry, uniforms, equipment and motion. Model visible apron staff first. Indoor gate agents and cleaners can stay as icons if roofs obscure them. Check at 1x and 2x before authoring close detail.
- Recombine terminal bays for extensions and new terminals. Reuse AF01 for a second runway. Use empty plot, active site, partial shell and finished building for growth. A relevant completed upgrade and sustained demand are both required. Decorative activity must not affect flight outcomes.
- [Certain] [Existing inventory](Art/Inventory-v1.1.csv) lists Cairo-05 Blender and FigCraft sources, sand and asphalt maps and trial fire engines pending rights review. [Likely] Audit these before commissioning replacements. Keep editable Blender masters separate from runtime GLBs. Check scale, pivot, masks, rights and reimport against the [asset specification](ASSET-SPECIFICATION-v0.2.md).
- Cut first if scope grows too large — off-camera interiors, redundant special paints, additional hotels and venues, then duplicate fleet silhouettes. Keep operational cues, airport identity and comparable career choices.
- Before production, split approved kits into files and record source, rights, owner, cost, verification and status. This catalogue covers visible world assets and supporting graphics. Audio, complete menu design and localization need separate inventories.

## Next review

Keep the 16-city roster closed. Agree asset ownership, the trial brief and the common export contract before any generation. Keep the first aircraft class open.
## CT13 Nice | Riviera Race Weekend

[Certain] Owner proposed a Monaco-inspired motorsport event. Nice is approved as CT13. [Nice airport event brochure](https://www.nice.aeroport.fr/content/download/37881/file/ANCA_Plaquette_Hub_Business_2025.pdf?version=10#page=14) identifies the Monaco race as a source of airport traffic.
[Likely] Use Nice as the playable airport and an original fictional street race as regional demand. Show advance team charters, VIP arrivals and a concentrated post-race departure wave alongside scheduled flights. Test parking pressure before adding new mechanics. Keep the race off-map.
[Likely] Event extras are proposals outside the totals. AIR uses AC01, AC03, AC07 and SP01, SP03. VEH uses RD04, RD12 and RD11. BLD owns LK13. MAP owns CT13. GOD uses UI03 and scheduled demand. Proposed new art is an original event card and coach graphics. No real series or sponsor branding. Defer helicopters and a visible circuit. Working title pending review.

## Signature events | Dubai and New Zealand | Proposed scope

[Certain] Owner suggested a Dubai shopping festival and reusing the football final for rugby in New Zealand. Auckland is confirmed as CT14. Event details are proposals.

| Event | Shared assets and rules | Event-specific work | Airport decision |
|---|---|---|---|
| Dubai shopping festival | CT10, BL10 shopping center, HT01 hotel, RD04 coaches, RD11 freight trucks, UI03 calendar | Original festival graphics and lit retail facades. Schedule stock deliveries ahead of repeated visitor waves. | Preserve capacity for ordinary flights across several busy shifts. |
| Auckland rugby final | SP01 charter, RD04 coaches, PE04 spectators, UI03, optional ST02 stadium shell | Original team colors and rugby event card. If visible, swap field markings and goalposts. No need for a second stadium model. | Prepare for a concentrated supporter departure wave. Test an extra-time delay that puts it into the evening peak. |

[Likely] Reuse a scheduled sports final with configurable team flights, supporter waves, kickoff, finish and departure offsets. Keep the match off-map unless it fits the overhead view. Show the updated forecast if the match runs late. Keep decorative traffic independent of flight outcomes. Reuse only the scheduling layer for retail demand. A short festival alone cannot trigger permanent growth.
[Likely] Reuse the stadium shell if visible and keep rugby variations within the existing kits for planning.

## Event diversity review | 30 December 2026 | Proposal
[Certain] Owner previously allowed up to 14 cities before approving New York and later Riyadh, challenges duplicate football and racing events, raised Barcelona as an alternative and asked about marine wildlife. This supersedes the assumption that Auckland requires dropping Innsbruck. Nice is approved for slot 13. Auckland is confirmed for slot 14.

[Likely] Keep football, racing and rugby distinct from the Riyadh wrestling production. Cairo football, Nice racing and Auckland rugby. Distinguish advance team parking, multi-day VIP parking and a delayed departure wave respectively. Replace London tennis with theatre opening week, Innsbruck winter sports with snow disruption, Miami racing with cruise transfers and Singapore racing with a port backlog shifting urgent cargo to air. All scenarios are fictional proposals.

[Certain] 30 December 2026. CT02 is the Azores. [Likely] Test Ponta Delgada with enough visible ocean at 1x before producing EN13, MV01 or FX14. These three Alpha planning entries are conditional. Defer dolphins and additional whale species.

[Likely] Separate forecastable tourism demand from optional sightings. A weather cancellation can bunch tour departures. A whale surfacing or diving is ambient only. Reuse EN06 water, RD04 coach and UI03 calendar. Trial one humpback, blow, wake and one excursion boat only if water is visible at gameplay zoom. No production authorized.

References for setting only [Azores](https://www.visitazores.com/index.php/en/explore/futurismo-azores-adventures), [Tromsø](https://www.visittromso.no/changes-in-whale-migration-patterns), [Miami](https://www.miamiandbeaches.com/things-to-do/cruising-from-miami/getting-to-portmiami), [Porto](https://visitporto.travel/storage/01HRWD4MZ1QB9BAJJ99A5QAQ7D.pdf#page=5).

## CT03 Barcelona approved | 30 December 2026
[Certain] Barcelona replaces Heraklion. [Likely] Focus on summer turnover pressure. Test overlapping international arrivals and departures with limited free gates. Differentiate from Nice race traffic and the Azores island setting. Keep Mediterranean shoreline, airport hotels and coach traffic. Reserve downtown icons for menu art.
[Certain] [Aena passenger data](https://www.aena.es/doc/detalleprensa/250912-bcn-estadisticas-agosto.pdf) records 11,213,329 passengers across July and August 2025. This measures airport traffic, not tourist counts.
## CT16 Riyadh | 30 December 2026
[Certain] Owner chose Riyadh inspired by the [WWE announcement](https://corporate.wwe.com/about/news/2026/12-15-2026). This supersedes the 15-city cap.
[Likely] Create a fictional two-night wrestling show with original branding. A delayed freighter carrying stage equipment competes with incoming fan charters for apron capacity before opening night. Reuse the arena only if visible. Timing, title and mechanics remain proposals.