> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. This document is a historical reference.

# World of Runways | Asset inventory v0.3

30 December 2026 | Production planning draft | [Filterable register](ASSET-INVENTORY-v0.3.csv)

[Certain] This revision reconciles [v0.2](ASSET-INVENTORY-v0.2.md) with the [Art Bible](ART-BIBLE-v1.0.md) and [owner decisions through 9.10](VISUAL-DECISIONS-v0.1.md). Use the [production plan](ART-PRODUCTION-PLAN-v0.1.md) for handoffs and the [Cairo PRD](CAIRO-COMPATIBILITY-TRIAL-PRD-v0.1.md) for test procedures. Planning only. Trial execution requires separate approval. Bulk work requires a successful reviewed trial and explicit owner authorization.

## What changed

[Certain] The register contains **275 through-release planning rows**, two optional expansion rows and one measurement fixture. Rows include proposals, conditional items, configurations and shared work. Counts cannot measure finished assets, files, labor or progress.

| Reconciliation | Change | Running rows |
|---|---:|---:|
| v0.2 through release | | 253 |
| Replace 23 airline rows with 15 home and 13 specialist identities | +5 | 258 |
| Replace one OP01 family row with 16 destination designs | +15 | 273 |
| Separate the later towbarless tug from conventional GS01 | +1 | 274 |
| Track the detachable pushback bar separately from ER03 recovery gear | +1 | 275 |

[Likely] Row granularity is an editorial choice. Count terminal architecture once per LK. TM rows describe functions and shared modules. Keep crew work within AN02 pending role selection. Additional clips, paint fits, screens and local variants remain open below. Composite keys and numbered role labels are planning references only.

## Milestones and how to filter

[Certain] Iteration 01 is owner-led learning with no production art. The independent Cairo trial overlaps later phases. Never add trial participation to release totals. Historical P/S/A/B/R allocations were 18/51/67/103/14. They remain proposals. X contains EX01 and SP07 together.

[Likely] Filter Trial for T (direct trial work), part (only the stated subset) and link (proposed inputs to confirm). A dash means outside the trial. LegacyPhase preserves the old allocation where the row survived. Open means no inherited individual phase. Fixture is outside game content. Use Trial first when planning Cairo.

| Proposed lead | Traffic P | Cairo slice S | Alpha A | Beta B | Polish R | Open | Release pool | Optional X |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| AIR | 3 | 3 | 8 | 25 | 8 | 13 | 60 | 2 |
| VEH | 0 | 24 | 20 | 22 | 1 | 2 | 69 | 0 |
| BLD | 9 | 14 | 25 | 31 | 2 | 16 | 97 | 0 |
| MAP | 2 | 2 | 7 | 18 | 0 | 0 | 29 | 0 |
| GOD | 4 | 6 | 5 | 5 | 0 | 0 | 20 | 0 |
| **Rows** | **18** | **49** | **65** | **101** | **11** | **31** | **275** | **2** |

[Certain] The lower inherited counts reflect removal of eight old operator placeholders and the single S tower row. The old Cairo slice allocation remains 51 in v0.2. No change to milestone commitments follows from reclassification.

## Closed Cairo trial scope

[Certain] Decisions 9.1-9.10 govern the following scope. No flight timing or gameplay rules follow from the animations.

| Package | Required coverage | Boundary |
|---|---|---|
| CT01, LK01, TM02, AF03 | Complete initial Cairo terminal before joint testing. One measured stand, lane, stop and mounting references on a limited site | No full airport, expansion builds or certification of other bays |
| AC01, FX02 | One evolving production-intent aircraft, measured blockout to finished candidate. UVs, masks, asymmetric test mark, two independent instances and reordered reimport | No concept selection here. Preserve all 12 studies and pause after 5.10 |
| GS01 and bar, AN02 | Conventional tug and detachable bar. Animate approach, crew handling and coordination, coupling, push, turn, release and withdrawal | Towbarless model later. ER03 remains separate. Crew roles and headcount open |
| TM03, AN09 | Reusable bridge. Measure reach and clearances, then animate extension, docking, disconnect and return | Stairs and lift clips later. Stow bridge for pushback |
| FX01 and reference | Representative pavement, local wear isolation, one-metre object and orientation check | No complete weather system or performance certification |

[Likely] Cross-check TM01 shell, AN01 wheel motion, WK01, AN04 signals and AN08 handling against the required sequence. Use only needed portions. Record grip anchors, approach paths and joint limits. Technical owns geometry rules, operational state, saves and timing. Animation never advances readiness, construction or payments. Retain baggage, boarding and remaining turnaround for later milestones.

## Fleet and branding

[Certain] [Fleet tracker](Art/Aircraft/Review-01/Fleet.csv) covers AC01-24 across six neutral makers. The proposed split is 14 original bases, seven edits and three shared configurations. AC10/15/23 share AC01/09/21 respectively if validated. SP01-06 are overlays. Check heavy and cargo envelopes before generalizing. [Home names](AIRLINE-NAMES-v0.1.md) cover 16 destinations through 15 identities. Miami and New York share LV14.

[Certain] Historical crosswalk only. LV02 and LV12 represented charter, LV04 regional, LV05 business, LV08 cargo, LV10 low-cost and LV11 premium. LV09 is superseded. Home carriers cover long-haul visits. Specialist names and permanent IDs remain parked after 5.8. The 13 role rows carry no implied old ID assignments.

[Likely] Track each mark and palette once. For each justified paint application capture operator or role, service demand, AC configuration, UV revision, mask, logo direction, fit evidence and status. Request actual pairings from technical planning. Verify coverage and record omissions. Avoid commissioning all 672 theoretical pairs. Count SP overlays separately.

## Variant work inside the rows

[Certain] Each CT pairs with the matching LK and OP01 design. The default across 16 destinations blends minor extensions into the original roof and gives major additions newer treatments while retaining local identity. Record exceptions per site. Cairo uses the default.

[Likely] Estimate the following work separately before dispatch. Keep [city briefs and event proposals](ASSET-INVENTORY-v0.2.md#city-coverage) as references. No event or local exception is approved by inclusion here.

| Family | Reuse and additional effort |
|---|---|
| CT, LK, OP, TM, AF, UR | CT owns placement and growth plots. LK owns bespoke architecture. Share support kits, fittings and airfield equipment. Price climate roofs, localized signage, construction stages and wear effects separately |
| BL, HT, ST, EN, MV | Share regional families. Check landmark, stadium and wildlife visibility. EN13, MV01 and FX14 remain conditional on visible Azores water |
| RD, GS, ER, CW | Multiple designs for frequent service vehicles, one initial model per specialist type. Separate geometry edits, equipment rigs, airport, airline and contractor paints, regional emergency markings and signature road vehicles |
| WK, PE, AN | Share body rigs, clothing and clips. Track regional, contractor and airline uniforms, group movement, seasonal and event variations, individual bags and handoffs. Test silhouette and motion before fine detail |
| UI, FX | Separate HUD and warning states, menu templates, management panels, destination art and crops, event illustrations, airline marks, localization and integration. Track effects, lighting and preset regressions separately |

[Certain] [Source inventory](Art/Inventory-v1.1.csv) remains the provenance record. Preserve originals, rejected work and labs. Meshy fire-engine rights, Horus emblem review and independent master backup remain open. Blender masters, GLB interchange and owner-led Godot 4 with GDScript remain the baseline.

## Detailed register

[Likely] AIR covers aircraft and identities, VEH vehicles and people, BLD buildings and airfield, MAP layouts and environments, GOD owner-led runtime integration. Links show selected parents or dependencies. Historical proposals do not grant implementation approval.

### AIR - Aircraft, operators and flight overlays

| Key | Work | Deliverable | Links | Trial | Legacy phase |
|---|---|---|---|---|---|
| AC01 | Base | Medium narrow-body twinjet (maker A, Base) | GS01, TM03, FX02 | T | P |
| AC02 | Base | Short regional turboprop (maker C, Base) | - | - | S |
| AC03 | Base | Light business jet (maker D, Base) | - | - | A |
| AC04 | Base | Single-engine trainer (maker E, Base) | - | - | A |
| AC05 | Base | Regional jet (maker C, Base) | - | - | A |
| AC06 | Geometry edit | Long narrow-body (maker A, Edit AC01) | AC01 | - | A |
| AC07 | Base | Large business jet (maker D, Base) | - | - | B |
| AC08 | Base | Second narrow-body twinjet (maker B, Base) | - | - | B |
| AC09 | Base | Long-range wide-body twin (maker F, Base) | - | - | B |
| AC10 | Configuration | Medium freighter (maker A, Share AC01) | AC01 | - | B |
| AC11 | Geometry edit | Short narrow-body (maker A, Edit AC01) | AC01 | - | B |
| AC12 | Base | Heavy passenger jet (maker B, Base) | - | - | B |
| AC13 | Base | Second regional jet (maker C, Base) | - | - | R |
| AC14 | Base | Super-heavy passenger jet (maker A, Base) | - | - | R |
| AC15 | Configuration | Heavy freighter (maker F, Share AC09) | AC09 | - | R |
| AC16 | Geometry edit | Long regional turboprop (maker C, Edit AC02) | AC02 | - | B |
| AC17 | Geometry edit | High-capacity regional jet (maker C, Edit AC05) | AC05 | - | B |
| AC18 | Geometry edit | Midsize business jet (maker D, Edit AC03) | AC03 | - | R |
| AC19 | Geometry edit | Extended narrow-body (maker B, Edit AC08) | AC08 | - | R |
| AC20 | Base | Midrange wide-body twin (maker B, Base) | - | - | B |
| AC21 | Base | Island commuter twin (maker E, Base) | - | - | B |
| AC22 | Base | Oversize freight carrier (maker F, Base) | - | - | B |
| AC23 | Configuration | Island cargo feeder (maker E, Share AC21) | AC21 | - | R |
| AC24 | Geometry edit | Heavy nose-loading freighter (maker B, Edit AC12) | AC12 | - | R |
| LV01 | Identity | Horus Airways - Egypt home (CT01) | CT01 | - | S |
| LV03 | Identity | Azulejo Skies - Portugal home (CT02 Azores) | CT02 | - | A |
| LV06 | Identity | Saffron Arc Airlines - Spain home (CT03 Barcelona) | CT03 | - | B |
| LV07 | Identity | Fjordlight Air - Norway home (CT04) | CT04 | - | B |
| LV13 | Identity | Heather Crown Airways - United Kingdom home (CT08 London) | CT08 | - | A |
| LV14 | Identity | Sequoia Crest Airways - United States home (CT09 Miami and CT15 New York) | CT09, CT15 | - | A |
| LV15 | Identity | Alpine Waltz Air - Austria home (CT05 Innsbruck) | CT05 | - | B |
| LV16 | Identity | Orchid Straits Airways - Singapore home (CT06) | CT06 | - | B |
| LV17 | Identity | Lantern Wake Airways - China home (CT07 Hong Kong, proposed local motifs) | CT07 | - | B |
| LV18 | Identity | Dune Airways - United Arab Emirates home (CT10 Dubai) | CT10 | - | B |
| LV19 | Identity | Momiji Arc Air - Japan home (CT11 Tokyo) | CT11 | - | B |
| LV20 | Identity | Arara Wing Airlines - Brazil home (CT12 Rio de Janeiro) | CT12 | - | B |
| LV21 | Identity | Mistral Bloom Airways - France home (CT13 Nice) | CT13 | - | B |
| LV22 | Identity | Kauri Dawn Airways - New Zealand home (CT14 Auckland) | CT14 | - | B |
| LV23 | Identity | Najd Crest Airways - Saudi Arabia home (CT16 Riyadh) | CT16 | - | B |
| Low-cost 1 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Low-cost 2 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Low-cost 3 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Regional 1 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Regional 2 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Premium 1 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Premium 2 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Charter 1 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Charter 2 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Cargo/express 1 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Cargo/express 2 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Private 1 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| Private 2 | Identity | Specialist, name and ID parked | Fleet fit open | - | Open |
| SP01 | Overlay | Team charter on AC01 | AC01 | - | S |
| SP02 | Overlay | Air ambulance on AC03 | AC03 | - | A |
| SP03 | Overlay | Celebrity flight on AC07 | AC07 | - | B |
| SP04 | Overlay | Government delegation on AC09 | AC09 | - | B |
| SP05 | Overlay | Relief cargo on AC10 | AC10 | - | B |
| SP06 | Overlay | Head of state on AC12 | AC12 | - | R |
| SP07 | Overlay | Escort or airshow pair on EX01 | EX01 | - | X |
| EX01 | Base | Original twin-tail display jet | - | - | X |
| FX02 | Material | UV paint masks, directional logo and isolation | AC, LV | T | P |
| AN01 | Clip set | Taxi, roll, rotation, touchdown and gear | AC gear | link | P |

### VEH - Ground fleet, workers, passengers and motion

| Key | Work | Deliverable | Links | Trial | Legacy phase |
|---|---|---|---|---|---|
| RD01 | Vehicle | Sedan | - | - | S |
| RD02 | Derivative | Taxi from RD01 | RD01 | - | S |
| RD03 | Vehicle | Minibus | - | - | S |
| RD04 | Vehicle | Charter coach | - | - | S |
| RD05 | Vehicle | Hatchback | - | - | A |
| RD06 | Vehicle | SUV | - | - | A |
| RD07 | Vehicle | Delivery van | - | - | A |
| RD08 | Vehicle | Box truck | - | - | A |
| RD09 | Vehicle | City bus | - | - | B |
| RD10 | Vehicle | Pickup | - | - | B |
| RD11 | Vehicle | Articulated freight truck | - | - | B |
| RD12 | Derivative | Limousine from RD01 | RD01 | - | R |
| GS01 | Equipment | Conventional pushback tug | AC01, bar, AN02 | T | S |
| GS01 / bar | Component | Detachable pushback towbar | GS01, AC01 | T | Open |
| Towbarless | Vehicle | Towbarless tug, ID pending | Cradle, AN02 | - | Open |
| GS02 | Equipment | Baggage tractor | - | - | S |
| GS03 | Equipment | Baggage cart | - | - | S |
| GS04 | Equipment | Belt loader | - | - | S |
| GS05 | Equipment | Fuel tanker | - | - | S |
| GS06 | Equipment | Mobile stairs | - | - | A |
| GS07 | Derivative | Passenger bus from RD04 | RD04 | - | A |
| GS08 | Equipment | Catering lift truck | - | - | A |
| GS09 | Equipment | Ground power cart | - | - | A |
| GS10 | Equipment | Cargo high loader | - | - | B |
| GS11 | Equipment | Dolly train | - | - | B |
| GS12 | Equipment | Water truck | - | - | B |
| GS13 | Equipment | Waste service truck | - | - | B |
| GS14 | Derivative | Follow-me car from RD06 | RD06 | - | B |
| GS15 | Equipment | Deicing truck | - | - | B |
| GS16 | Equipment | Snowplow | - | - | B |
| ER01 | Rescue | Airport fire engine | Rights review | - | S |
| ER02 | Rescue | Ambulance | - | - | S |
| ER03 | Rescue | Recovery towbar, separate from pushback | GS01 recovery | - | S |
| ER04 | Derivative | Response SUV from RD06 | RD06 | - | A |
| ER05 | Derivative | Police car from RD01 | RD01 | - | B |
| CW01 | Equipment | Excavator | - | - | S |
| CW02 | Equipment | Dump truck | - | - | S |
| CW03 | Equipment | Mobile crane | - | - | A |
| CW04 | Equipment | Concrete mixer | - | - | A |
| CW05 | Equipment | Tower crane | - | - | B |
| CW06 | Equipment | Road roller | - | - | B |
| WK01 | Staff role | Marshaller, possible crew role | AN04 | link | S |
| WK02 | Staff role | Baggage handler | - | - | S |
| WK03 | Staff role | Construction worker | - | - | S |
| WK04 | Staff role | Firefighter | - | - | S |
| WK05 | Staff role | Gate agent | - | - | A |
| WK06 | Staff role | Ramp technician | - | - | A |
| WK07 | Staff role | Paramedic | - | - | A |
| WK08 | Staff role | Security officer | - | - | A |
| WK09 | Staff role | Pilot | - | - | B |
| WK10 | Staff role | Cabin crew | - | - | B |
| WK11 | Staff role | Cleaner | - | - | B |
| WK12 | Staff role | Fuel operator | - | - | B |
| PE01 | Passenger / group | Passenger with luggage | - | - | A |
| PE02 | Passenger / group | Commuter | - | - | A |
| PE03 | Ambient role | Pitch player | - | - | B |
| PE04 | Passenger / group | Spectator | - | - | B |
| AN02 | Clip set | Crewed coupling, pushback, turn and release | GS01, bar, AC01, crew | T | S |
| AN03 | Clip set | Baggage and belt cycle | WK02, GS02-04 | - | S |
| AN04 | Clip set | Marshal signals, possible subset for T | WK01 | link | S |
| AN05 | Clip set | Vehicle queue and release | - | - | S |
| AN06 | Clip set | Work and dig | CW01, WK03 | - | S |
| AN07 | Clip set | Rescue and tow | ER01-03 | - | S |
| AN08 | Clip set | Walk, idle and carry, possible subset for T | WK, PE rigs | link | A |
| AN09 | Clip set | Animated bridge in T, stairs and lift later | TM03, GS06/08 | part | A |
| AN11 | Clip set | Pitch gathering play and dispersal | ST01, PE03 | - | B |
| AN12 | Clip set | Snow clearing and deicing | GS15/16 | - | B |
| AN13 | Clip set | Cargo transfer | GS10/11 | - | B |
| MV01 | Conditional | Whale-watching excursion boat with wake attachment, reusable on coastal maps | EN06, FX14 | - | A |

### BLD - Terminals, towers, airfield and local kits

| Key | Work | Deliverable | Links | Trial | Legacy phase |
|---|---|---|---|---|---|
| TM01 | Module | Check-in hall shell within local terminal | LK | link | P |
| TM02 | Module | Gate bay within local terminal | LK, AF03 | T | P |
| TM03 | Module | Reusable articulated jet bridge | TM02, AC01, AN09 | T | S |
| TM04 | Module | Entrance canopy | - | - | S |
| TM05 | Module | Concourse link | - | - | A |
| TM06 | Module | Arrivals hall | - | - | A |
| TM07 | Module | Baggage hall | - | - | A |
| TM08 | Module | Bus gate | - | - | A |
| TM09 | Module | Pier end | - | - | B |
| TM10 | Module | International hall | - | - | B |
| TM11 | Module | Satellite hall | - | - | B |
| TM12 | Module | Extension joint | - | - | B |
| OP01 / CT01 | Tower | Cairo control tower | LK01 | - | Open |
| OP01 / CT02 | Tower | Azores control tower | LK02 | - | Open |
| OP01 / CT03 | Tower | Barcelona control tower | LK03 | - | Open |
| OP01 / CT04 | Tower | Tromso control tower | LK04 | - | Open |
| OP01 / CT05 | Tower | Innsbruck control tower | LK05 | - | Open |
| OP01 / CT06 | Tower | Singapore control tower | LK06 | - | Open |
| OP01 / CT07 | Tower | Hong Kong control tower | LK07 | - | Open |
| OP01 / CT08 | Tower | London control tower | LK08 | - | Open |
| OP01 / CT09 | Tower | Miami control tower | LK09 | - | Open |
| OP01 / CT10 | Tower | Dubai control tower | LK10 | - | Open |
| OP01 / CT11 | Tower | Tokyo control tower | LK11 | - | Open |
| OP01 / CT12 | Tower | Rio de Janeiro control tower | LK12 | - | Open |
| OP01 / CT13 | Tower | Nice control tower | LK13 | - | Open |
| OP01 / CT14 | Tower | Auckland control tower | LK14 | - | Open |
| OP01 / CT15 | Tower | New York control tower | LK15 | - | Open |
| OP01 / CT16 | Tower | Riyadh control tower | LK16 | - | Open |
| OP02 | Support kit | Radar | - | - | S |
| OP03 | Support kit | Rescue station | - | - | S |
| OP04 | Support kit | Weather station | - | - | A |
| OP05 | Support kit | Maintenance hangar | - | - | A |
| OP06 | Support kit | Fuel depot | - | - | A |
| OP07 | Support kit | Service garage | - | - | A |
| OP08 | Support kit | Parking deck | - | - | A |
| OP09 | Support kit | Freight terminal | - | - | B |
| OP10 | Support kit | Deicing depot | - | - | B |
| OP11 | Support kit | General aviation hangar | - | - | B |
| OP12 | Support kit | Utility substation | - | - | B |
| AF01 | Airfield kit | Runway including thresholds and end numbers | - | - | P |
| AF02 | Airfield kit | Taxiway straights curves and junctions | - | - | P |
| AF03 | Airfield kit | One stand in T, apron and overflow later | CT01, TM02, FX01 | part | P |
| AF04 | Airfield kit | Holding lines arrows and signs | - | - | P |
| AF05 | Airfield kit | Windsock | - | - | P |
| AF06 | Airfield kit | Runway and taxi lights | - | - | S |
| AF07 | Airfield kit | Work barriers and closure crosses | - | - | S |
| AF08 | Airfield kit | Rapid exit | - | - | A |
| AF09 | Airfield kit | Drains and culverts | - | - | A |
| AF10 | Airfield kit | Perimeter fence and gate | - | - | A |
| AF11 | Airfield kit | Approach light gantry | - | - | B |
| AF12 | Airfield kit | Deicing pad | - | - | B |
| BL01 | Regional kit | Low-rise homes | - | - | S |
| BL02 | Regional kit | Apartment block | - | - | S |
| BL03 | Regional kit | Corner shops | - | - | S |
| BL04 | Regional kit | Office block | - | - | A |
| BL05 | Regional kit | Warehouse | - | - | A |
| BL06 | Regional kit | School | - | - | A |
| BL07 | Regional kit | Parking lot | - | - | A |
| BL08 | Regional kit | Workshop | - | - | A |
| BL09 | Regional kit | Hospital | - | - | B |
| BL10 | Regional kit | Shopping center | - | - | B |
| BL11 | Regional kit | Residential tower | - | - | B |
| BL12 | Regional kit | Transit station | - | - | B |
| HT01 | Hotel kit | Airport business hotel | - | - | A |
| HT02 | Hotel kit | Coastal resort | - | - | B |
| HT03 | Hotel kit | Landmark luxury hotel | - | - | R |
| ST01 | Venue | Five-a-side pitch | - | - | S |
| ST02 | Venue | Football stadium bowl | - | - | B |
| ST03 | Venue | Multipurpose arena | - | - | R |
| UR01 | Urban kit | Roads junctions and sidewalks | - | - | S |
| UR02 | Urban kit | Street lamps | - | - | S |
| UR03 | Urban kit | Roof tanks vents and aerials | - | - | S |
| UR04 | Urban kit | Courtyard walls | - | - | S |
| UR05 | Urban kit | Bus stops and benches | - | - | A |
| UR06 | Urban kit | Parking and street signs | - | - | A |
| UR07 | Urban kit | Scaffolding foundations and unfinished floors | - | - | A |
| UR08 | Urban kit | Overpass and ramps | - | - | B |
| UR09 | Urban kit | Seawall and quay | - | - | B |
| UR10 | Urban kit | Utility poles | - | - | B |
| FX01 | Material | Pavement sample in T, asphalt, concrete, seams and paint | AF01-03 | part | P |
| AN10 | Clip set | Building stage changes | UR07, projects | - | A |
| LK01 | Local kit | Complete initial terminal in T, local streets later | CT01, TM | part | P |
| LK02 | Local kit | Azores island terminal, dark stone walls and coastal roof details | CT02, TM | - | A |
| LK03 | Local kit | Barcelona terminal, Mediterranean roof details and coach bays | CT03, TM | - | B |
| LK04 | Local kit | Tromso local terminal, roof and street details | CT04, TM | - | B |
| LK05 | Local kit | Innsbruck local terminal, roof and street details | CT05, TM | - | B |
| LK06 | Local kit | Singapore local terminal, roof and street details | CT06, TM | - | B |
| LK07 | Local kit | Hong Kong local terminal, roof and street details | CT07, TM | - | B |
| LK08 | Local kit | London local terminal, roof and street details | CT08, TM | - | A |
| LK09 | Local kit | Miami, Florida terminal canopy, hotel facades and palm-lined street details | CT09, TM | - | A |
| LK10 | Local kit | Dubai local terminal, roof and street details | CT10, TM | - | B |
| LK11 | Local kit | Tokyo local terminal, roof and street details | CT11, TM | - | B |
| LK12 | Local kit | Rio de Janeiro local terminal, roof and street details | CT12, TM | - | B |
| LK13 | Local kit | Nice business terminal, Riviera facades and VIP pickup zone | CT13, TM | - | B |
| LK14 | Local kit | Auckland terminal frontage, covered coach bays and local waterfront details | CT14, TM | - | B |
| LK15 | Local kit | New York terminal frontage, taxi ranks and elevated access roads | CT15, TM | - | B |
| LK16 | Local kit | Riyadh terminal frontage, shaded pickups and event freight staging area | CT16, TM | - | B |

### MAP - Destinations and terrain

| Key | Work | Deliverable | Links | Trial | Legacy phase |
|---|---|---|---|---|---|
| CT01 | Layout | Cairo, limited site in T | LK01, LV01 | part | P |
| CT02 | Layout | Azores (Portugal), proposed Ponta Delgada | LK02, LV03 | - | A |
| CT03 | Layout | Barcelona | LK03, LV06 | - | B |
| CT04 | Layout | Tromso | LK04, LV07 | - | B |
| CT05 | Layout | Innsbruck | LK05, LV15 | - | B |
| CT06 | Layout | Singapore | LK06, LV16 | - | B |
| CT07 | Layout | Hong Kong | LK07, LV17 | - | B |
| EN01 | Environment | Desert ground | - | - | P |
| EN02 | Environment | Palm cluster | - | - | S |
| EN03 | Environment | Dry shrubs | - | - | S |
| EN04 | Environment | Broadleaf trees | - | - | A |
| EN05 | Environment | Grass and hedges | - | - | A |
| EN06 | Environment | River or coastal water | - | - | A |
| EN07 | Environment | Rocky slope | - | - | B |
| EN08 | Environment | Conifers | - | - | B |
| EN09 | Environment | Snow banks | - | - | B |
| EN10 | Environment | Alpine backdrop | - | - | B |
| EN11 | Environment | Tropical canopy | - | - | B |
| EN12 | Environment | Reclaimed shoreline | - | - | B |
| EN13 | Conditional | Humpback whale with surfacing and dive motion, optional ambient story | EN06, FX14 | - | A |
| CT08 | Layout | London | LK08, LV13 | - | A |
| CT09 | Layout | Miami | LK09, LV14 | - | A |
| CT10 | Layout | Dubai | LK10, LV18 | - | B |
| CT11 | Layout | Tokyo | LK11, LV19 | - | B |
| CT12 | Layout | Rio de Janeiro | LK12, LV20 | - | B |
| CT13 | Layout | Nice | LK13, LV21 | - | B |
| CT14 | Layout | Auckland | LK14, LV22 | - | B |
| CT15 | Layout | New York | LK15, LV14 | - | B |
| CT16 | Layout | Riyadh | LK16, LV23 | - | B |

### GOD - Runtime presentation and interface

| Key | Work | Deliverable | Links | Trial | Legacy phase |
|---|---|---|---|---|---|
| FX03 | Effect | Wind and route cues | - | - | P |
| FX04 | Effect | Incident and closure cues | - | - | P |
| FX05 | Effect | Night lighting | - | - | S |
| FX06 | Effect | Heat and dust | - | - | S |
| FX07 | Effect | Rain wetness and spray | - | - | S |
| FX08 | Effect | Construction dust and beacons | - | - | S |
| FX09 | Effect | Fog | - | - | A |
| FX10 | Effect | Emergency lights and foam | - | - | A |
| FX11 | Effect | Snow and ice | - | - | B |
| FX12 | Effect | Deicing spray | - | - | B |
| FX13 | Effect | Tropical downpour | - | - | B |
| UI01 | Interface | Selection routes and runway badges | Flight states | - | P |
| UI02 | Interface | Warning pair fuel wind and closure symbols | Alert states | - | P |
| UI03 | Interface | Calendar, event cards and illustration fits | Event schedule | - | S |
| UI04 | Interface | Construction and upgrade icons | Project states | - | S |
| UI05 | Interface | World map and airport markers | CT01-16 | - | A |
| UI06 | Interface | Airline marks and contracts | LV identities | - | A |
| UI07 | Interface | Weather and season icons | Weather states | - | B |
| UI08 | Interface | Career offers, airport portraits and destination art | CT01-16 | - | B |
| FX14 | Conditional | Whale blow, surface ripples and boat wake effects | EN06/13, MV01 | - | A |

### Art - Measurement fixture

| Key | Work | Deliverable | Links | Trial | Legacy phase |
|---|---|---|---|---|---|
| 1 m reference | Fixture | Cube and heading marker | All leads | T | Fixture |
