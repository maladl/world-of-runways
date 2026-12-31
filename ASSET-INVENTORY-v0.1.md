# World of Runways | Proposed asset inventory v0.1

29 December 2026 · Art and assets · Owner review pending

[Certain] [GDD aircraft, construction, cities and events](world-of-runways-gdd-v0.4.md), [PRD prototype steps](world-of-runways-prd-v0.4.md), [visual decisions](VISUAL-DECISIONS-v0.1.md) and [technical checkpoint](TECHNICAL-DECISIONS-v0.1.md) are the inputs. Cairo is the first development map. The final launch list and fleet count are open. The owner approved original concept art first and distinctive fictional manufacturer design languages. No aircraft class was selected.

[Likely] Everything below is a planning proposal. Each ID counts one deliverable, which can be a map, kit, variant, role or effect. Totals measure scope, not meshes, hours, simultaneous objects or completed files. Count reusable pieces once. A first-use phase allows a placeholder. No production authorization.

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

If distinct jet escorts are required at launch, move EX01 and SP07 forward together. That means 16 aircraft designs including variants. Flight status does not grant new automatic priority or spacing rules.

## City coverage

[Likely] Four launch candidates and three expansion candidates. Build Cairo first. The proposed career order is Porto, Heraklion, then a choice between Cairo and Tromsø. Check equal difficulty before committing to the branch. The others are a pool, not three successive promotions. Local details below are art direction for adapted layouts, subject to reference review.

| Map | First pass | Terminal and surroundings | Local activity and shared dependencies |
|---|---|---|---|
| CT01 Cairo | P | Sand, flat roofs, courtyards, palm streets, compact pitch beside the neighborhood | S coach surge and ST01. A add HT01 growth site. B add ST02 only if visible. |
| CT02 Porto | A | Compact hall, warm tiled roof variant, riverside blocks | RD01 taxis, GS06 stairs, HT01, short turns |
| CT03 Heraklion | B | Low coastal terminal, pale roof variant, rocky shoreline | HT02, seasonal coaches, AF05 wind cue |
| CT04 Tromsø | B | Enclosed gates, steep roof variant, snowy waterfront | GS15–16, OP10, AF12, EN08–09, FX11–12 |
| CT05 Innsbruck | X | Compact apron, valley and alpine slopes | Reuse winter set and EN10 |
| CT06 Singapore | X | Tropical canopy, long concourse, hotel link | EN11, AF09 drainage, FX13, HT03 |
| CT07 Hong Kong | X | Dense towers, constrained shoreline and elevated access | EN12, UR08–09, BL11 and cargo traffic |

Each map includes a local terminal skin, one roof or terrain signature, an original airport layout, a world-map entry and lighting/weather setup. Count these within the map package. Use ST03 or HT03 only where framing supports them. A scheduled football match can exist off-map. A five-a-side pitch is a separate everyday story.

## Phase plan

| Code | First use | Review gate |
|---|---|---|
| Before P | Iteration 01 | Existing proxy only if approved. Select and move one aircraft. No new production art dependency. |
| P | Cairo traffic prototype | One reusable aircraft proxy, two stands, a runway, taxi links and readable cues. Test selection, movement and conflicts. |
| S | Cairo vertical slice | Add a second type, two liveries, a gate upgrade, event and recovery. Block out supporting scenery. Test a single stand before detailing every vehicle. |
| A | Alpha | Test reuse in Porto, six aircraft designs, basic growth and worker motion. |
| B | Beta | All four launch maps, twelve aircraft designs, winter operations and cargo. Validate readability and performance. |
| R | Release candidates | Three optional fleet additions, remaining paint and visible hero assets only. Move any essential new behavior into beta. |
| X | Expansion pool | Only after approval of maps or coordinated jet scenarios. |

## Inventory by first use

| Deliverable | P | S | A | B | R | X | Through release |
|---|---:|---:|---:|---:|---:|---:|---:|
| AC · Aircraft | 1 | 1 | 4 | 6 | 3 | 0 | 15 |
| LV · Airline identity sets | 0 | 2 | 3 | 4 | 3 | 0 | 12 |
| SP · Special flight presets | 0 | 1 | 1 | 3 | 1 | 1 | 6 |
| EX · Optional airframe | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| CT · Airport maps | 1 | 0 | 1 | 2 | 0 | 3 | 4 |
| RD · Street vehicles | 0 | 4 | 4 | 3 | 1 | 0 | 12 |
| GS · Ground service | 0 | 5 | 4 | 7 | 0 | 0 | 16 |
| ER · Rescue and security | 0 | 3 | 1 | 1 | 0 | 0 | 5 |
| CW · Construction equipment | 0 | 2 | 2 | 2 | 0 | 0 | 6 |
| WK · Worker roles | 0 | 4 | 4 | 4 | 0 | 0 | 12 |
| PE · Other people | 0 | 0 | 2 | 2 | 0 | 0 | 4 |
| TM · Terminal modules | 2 | 2 | 4 | 4 | 0 | 0 | 12 |
| OP · Airport facilities | 0 | 3 | 5 | 4 | 0 | 0 | 12 |
| AF · Airfield kits | 5 | 2 | 3 | 2 | 0 | 0 | 12 |
| BL · City building kits | 0 | 3 | 5 | 4 | 0 | 0 | 12 |
| HT · Hotels | 0 | 0 | 1 | 1 | 1 | 0 | 3 |
| ST · Sports venues | 0 | 1 | 0 | 1 | 1 | 0 | 3 |
| UR · Public space kits | 0 | 4 | 3 | 3 | 0 | 0 | 10 |
| EN · Landscape kits | 1 | 2 | 3 | 3 | 0 | 3 | 9 |
| FX · Surface and effect sets | 4 | 4 | 2 | 2 | 0 | 1 | 12 |
| AN · Motion sets | 1 | 6 | 3 | 3 | 0 | 0 | 13 |
| UI · Supporting graphics | 2 | 2 | 2 | 2 | 0 | 0 | 8 |
| **Total entries** | 17 | 51 | 57 | 63 | 10 | 9 | 198 |

## Item register

### AC · Aircraft

| ID | Phase | Deliverable |
|---|---|---|
| AC01 | P | Medium narrow-body twinjet |
| AC02 | S | Short regional turboprop |
| AC03 | A | Light business jet |
| AC04 | A | Single-engine trainer |
| AC05 | A | Regional jet |
| AC06 | A | Long narrow-body from AC01 |
| AC07 | B | Large business jet |
| AC08 | B | Second manufacturer's narrow-body |
| AC09 | B | Long-range wide-body twin |
| AC10 | B | Medium freighter from AC01 |
| AC11 | B | Short narrow-body from AC01 |
| AC12 | B | Heavy passenger jet |
| AC13 | R | Second regional jet |
| AC14 | R | Second heavy passenger jet |
| AC15 | R | Heavy freighter from AC09 |

### LV · Airline identity sets

| ID | Phase | Deliverable |
|---|---|---|
| LV01 | S | Cairo home |
| LV02 | S | Visiting charter |
| LV03 | A | Porto home |
| LV04 | A | Regional commuter |
| LV05 | A | Business aviation |
| LV06 | B | Heraklion home |
| LV07 | B | Tromsø home |
| LV08 | B | Cargo operator |
| LV09 | B | Long-haul visitor |
| LV10 | R | Low-cost carrier |
| LV11 | R | Premium carrier |
| LV12 | R | Second charter |

### SP · Special flight presets

| ID | Phase | Deliverable |
|---|---|---|
| SP01 | S | Team charter on AC01 |
| SP02 | A | Air ambulance on AC03 |
| SP03 | B | Celebrity flight on AC07 |
| SP04 | B | Government delegation on AC09 |
| SP05 | B | Relief cargo on AC10 |
| SP06 | R | Head of state on AC12 |
| SP07 | X | Escort or airshow pair on EX01 |

### EX · Optional airframe

| ID | Phase | Deliverable |
|---|---|---|
| EX01 | X | Original twin-tail display jet |

### CT · Airport maps

| ID | Phase | Deliverable |
|---|---|---|
| CT01 | P | Cairo |
| CT02 | A | Porto |
| CT03 | B | Heraklion |
| CT04 | B | Tromsø |
| CT05 | X | Innsbruck |
| CT06 | X | Singapore |
| CT07 | X | Hong Kong |

### RD · Street vehicles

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

### GS · Ground service

| ID | Phase | Deliverable |
|---|---|---|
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

### ER · Rescue and security

| ID | Phase | Deliverable |
|---|---|---|
| ER01 | S | Airport fire engine |
| ER02 | S | Ambulance |
| ER03 | S | Recovery tow bar for GS01 |
| ER04 | A | Response SUV from RD06 |
| ER05 | B | Police car from RD01 |

### CW · Construction equipment

| ID | Phase | Deliverable |
|---|---|---|
| CW01 | S | Excavator |
| CW02 | S | Dump truck |
| CW03 | A | Mobile crane |
| CW04 | A | Concrete mixer |
| CW05 | B | Tower crane |
| CW06 | B | Road roller |

### WK · Worker roles

| ID | Phase | Deliverable |
|---|---|---|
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

### PE · Other people

| ID | Phase | Deliverable |
|---|---|---|
| PE01 | A | Passenger with luggage |
| PE02 | A | Commuter |
| PE03 | B | Pitch player |
| PE04 | B | Spectator |

### TM · Terminal modules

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

### OP · Airport facilities

| ID | Phase | Deliverable |
|---|---|---|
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

### AF · Airfield kits

| ID | Phase | Deliverable |
|---|---|---|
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

### BL · City building kits

| ID | Phase | Deliverable |
|---|---|---|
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

### HT · Hotels

| ID | Phase | Deliverable |
|---|---|---|
| HT01 | A | Airport business hotel |
| HT02 | B | Coastal resort |
| HT03 | R | Landmark luxury hotel |

### ST · Sports venues

| ID | Phase | Deliverable |
|---|---|---|
| ST01 | S | Five-a-side pitch |
| ST02 | B | Football stadium bowl |
| ST03 | R | Multipurpose arena |

### UR · Public space kits

| ID | Phase | Deliverable |
|---|---|---|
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

### EN · Landscape kits

| ID | Phase | Deliverable |
|---|---|---|
| EN01 | P | Desert ground |
| EN02 | S | Palm cluster |
| EN03 | S | Dry shrubs |
| EN04 | A | Broadleaf trees |
| EN05 | A | Grass and hedges |
| EN06 | A | River or coastal water |
| EN07 | B | Rocky slope |
| EN08 | B | Conifers |
| EN09 | B | Snow banks |
| EN10 | X | Alpine backdrop |
| EN11 | X | Tropical canopy |
| EN12 | X | Reclaimed shoreline |

### FX · Surface and effect sets

| ID | Phase | Deliverable |
|---|---|---|
| FX01 | P | Asphalt concrete seams and paint |
| FX02 | P | Aircraft material and livery masks |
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
| FX13 | X | Tropical downpour |

### AN · Motion sets

| ID | Phase | Deliverable |
|---|---|---|
| AN01 | P | Aircraft taxi roll rotation touchdown and gear |
| AN02 | S | Tug coupling and pushback |
| AN03 | S | Baggage and belt cycle |
| AN04 | S | Marshal signals |
| AN05 | S | Vehicle queue and release |
| AN06 | S | Work and dig |
| AN07 | S | Rescue and tow |
| AN08 | A | Walk idle and carry |
| AN09 | A | Stairs bridge and lift |
| AN10 | A | Building stage changes |
| AN11 | B | Pitch gathering play and dispersal |
| AN12 | B | Snow clearing and deicing |
| AN13 | B | Cargo transfer |

### UI · Supporting graphics

| ID | Phase | Deliverable |
|---|---|---|
| UI01 | P | Selection routes and runway badges |
| UI02 | P | Warning pair fuel wind and closure symbols |
| UI03 | S | Calendar and event cards |
| UI04 | S | Construction and upgrade icons |
| UI05 | A | World map and airport markers |
| UI06 | A | Airline marks and contracts |
| UI07 | B | Weather and season icons |
| UI08 | B | Career offers and airport portraits |

## Reuse and scope controls

- Aircraft have 11 proposed base designs and 4 conversions or stretches (AC06, AC10, AC11, AC15). Treat each as a separate silhouette and check dimensions independently. Assign manufacturers after silhouette review. The six candidate gameplay profiles are trainer, private, commercial A/B, heavy and cargo. More silhouettes do not require more rules.
- Start with 12 operator identity sets as a smaller alternative to the earlier 20–30 estimate. Each includes a mark, palette and first compatible paint application. Additional airframe applications require separate fit checks. Special overlays belong to SP. No blanket airline-by-airframe matrix.
- Use shared worker geometry, uniforms, equipment and motion. Model visible apron staff first. Indoor gate agents and cleaners can stay as icons if roofs obscure them. Check at 1x and 2x before authoring close detail.
- Recombine terminal bays for extensions and new terminals. Reuse AF01 for a second runway. Use empty plot, active site, partial shell and finished building for growth. A relevant completed upgrade and sustained demand are both required. Decorative activity must not affect flight outcomes.
- [Certain] [Existing inventory](Art/Inventory-v1.1.csv) lists Cairo-05 Blender and FigCraft sources, sand and asphalt maps and trial fire engines pending rights review. [Likely] Audit these before commissioning replacements. Keep editable Blender masters separate from runtime GLBs. Check scale, pivot, masks, rights and reimport against the [asset specification](ASSET-SPECIFICATION-v0.2.md).
- Cut first if scope grows too large — off-camera interiors, redundant special paints, additional hotels and venues, then duplicate fleet silhouettes. Keep operational cues, airport identity and comparable career choices.
- Before production, split approved kits into files and record source, rights, owner, cost, verification and status. This catalogue covers visible world assets and supporting graphics. Audio, complete menu design and localization need separate inventories.

## Next review

Decide which cities belong in the release plan before locking local assets. Then review aircraft and special roles, ground traffic, people, architecture and phase assignments one category at a time.
