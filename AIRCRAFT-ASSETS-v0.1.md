# World of Runways | Aircraft asset brief v0.1

30 December 2026 | AIR session planning | Fleet roster approved

[Certain] Owner approved the 24-model roster AC01 through AC24 across six fictional manufacturers. Original concepts come first. The vertical camera limits visible detail. See [master inventory](ASSET-INVENTORY-v0.2.md) for shared IDs and [visual decisions](VISUAL-DECISIONS-v0.1.md) for approvals. No design, production run or spending is authorized.

[Likely] Estimate production for the roster at 14 original Blender masters, seven edited derivatives and three configurations using unchanged geometry. That is 21 geometry versions if all proposed edits survive review. A–F identify fictional manufacturers only. The phase column gives first use, including proxies. P = traffic prototype, S = Cairo slice, A = alpha, B = beta, R = release polish. Manufacturer letters are independent of phase codes.

[Certain] The six fictional aircraft manufacturers are geographically neutral. Distinguish them by engineering and design choices visible from above. Fictional airlines carry regional identity through branding and liveries. Working names only: A = Aerivenn, B = Gravarden, C = Cirrenza, D = Silquenne, E = Ternborne, F = Atlastrum. Names may change. Keep maker codes and aircraft IDs stable.

## Model register

| ID | Phase | Maker | Aircraft | Geometry | Visible feature or work |
|---|---|---|---|---|---|
| AC01 | P | A | Medium narrow-body twinjet | Base | Rounded wing tips and gently swept wings |
| AC02 | S | C | Short regional turboprop | Base | High straight wing and two propeller discs |
| AC03 | A | D | Light business jet | Base | Short fuselage, rear engines and compact tailplane |
| AC04 | A | E | Single-engine trainer | Base | One nose propeller and a rectangular wing |
| AC05 | A | C | Regional jet | Base | Compact swept wings and underslung engines |
| AC06 | A | A | Long narrow-body | Edit AC01 | Add fuselage sections fore and aft of wing |
| AC07 | B | D | Large business jet | Base | Long tapered wings and widely spaced aft engines |
| AC08 | B | B | Second narrow-body twinjet | Base | Angular swept tips and broader wing roots |
| AC09 | B | F | Long-range wide-body twin | Base | Wide fuselage and long raked wings |
| AC10 | B | A | Medium freighter | Share AC01 | Window mask, freight door markings and loader anchor |
| AC11 | B | A | Short narrow-body | Edit AC01 | Shorter body and adjusted wing-to-tail spacing |
| AC12 | B | B | Heavy passenger jet | Base | Four engines and tapered swept wings |
| AC13 | R | C | Second regional jet | Base | Rear engines and a wide T-tail planform |
| AC14 | R | A | Super-heavy passenger jet | Base | Broad double-deck body and four large nacelles |
| AC15 | R | F | Heavy freighter | Share AC09 | Cargo door and roof markings, separate loader anchor |
| AC16 | B | C | Long regional turboprop | Edit AC02 | Longer cabin and revised propeller nacelles |
| AC17 | B | C | High-capacity regional jet | Edit AC05 | Lengthen cabin and extend wing tips |
| AC18 | R | D | Midsize business jet | Edit AC03 | Stretch cabin and enlarge swept tailplane |
| AC19 | R | B | Extended narrow-body | Edit AC08 | Fuselage plugs and revised angular tips |
| AC20 | B | B | Midrange wide-body twin | Base | Short broad fuselage with angular tips |
| AC21 | B | E | Island commuter twin | Base | Compact high wing, twin props and twin tail |
| AC22 | B | F | Oversize freight carrier | Base | High swept wing, broad cargo body and four engines |
| AC23 | R | E | Island cargo feeder | Share AC21 | Freight panel and window mask, separate cargo anchor |
| AC24 | R | B | Heavy nose-loading freighter | Edit AC12 | Separate movable nose assembly and loading pivot |

## Family review

[Likely] A uses rounded tips, B uses angular tips, C specializes in regional aircraft, D in executive jets, E in small propeller aircraft and F in large transport aircraft. Review C and E together to separate their turboprops. Use the same neutral paint for the first overhead comparison. Test at 1x and 2x before assigning liveries. Use the Cairo reference framing, with realistic relative dimensions.

Start with AC01 beside AC08 and add AC02 and AC12 as size references. Check whether a player can see the different operational classes in daylight and at night. Manufacturer recognition is optional. If similar jets differ only in invisible detail, reuse components and avoid relying on the silhouette to convey timing.

Edit variants inherit the parent's components. Never stretch the whole mesh. Recheck wingspan, length, gear contact, pivots, UVs, markings, tow hitch and service points after edits. Share variants assume closed cargo doors. If a door must animate, budget a separate moving part and revise the count. AC24 is worth editing only if nose loading will be visible. Keep it as a shared configuration if that animation is cut.

## Special flights

[Likely] No additional launch airframes. Use a separate overlay and event card for each preset. Flight status and warnings stay independent of paint.

| Preset | Airframe | Art treatment |
|---|---|---|
| SP01 team or concert charter | AC01 | Reusable charter scheme with swappable team or tour graphic |
| SP02 medical | AC03 | Medical stripe and separate status icon |
| SP03 celebrity | AC07 | Executive livery and VIP badge on selection |
| SP04 delegation | AC09 | Fictional state markings |
| SP05 relief | AC10 | Aid graphics and optional pallet props |
| SP06 head of state | AC12 | Ceremonial dorsal stripe |
| SP07 optional display | EX01 | One original jet instanced twice. Expansion only |

## Boundary with the technical session

[Certain] Owner selected hybrid servicing. Service availability, staffing and upgrades affect turnaround. Ground vehicle animations represent work without requiring each vehicle to complete an independently simulated trip. Owner wants differences in gate time and speed across aircraft sizes. Individual model overrides within a class are open.

[Likely] AIR supplies dimensions, wheel and door positions, animation pivots and ground equipment anchors. Technical lead owns performance profiles and timing. Confirm the minimum data exchange before production. A model ID does not imply a separate gameplay profile. No illustrative timing or capacity numbers are approved.
