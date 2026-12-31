> [Certain] **[Start with the current project record](../CURRENT.md)** for Step 0, scope and approvals. Earlier resume instructions below are historical.

# World of Runways | Parallel sessions v1.5

28 December 2026 | Supersedes the single-session sequence in v1.4

[Certain] The owner requested two concurrent design sessions. Neither waits for the other. Use the [status](PROJECT-STATUS-v1.3.md), [PRD](world-of-runways-prd-v0.4.md) and [GDD](world-of-runways-gdd-v0.4.md) as shared read-only inputs. Keep each session's notes in its own file. Record the owner decision, remaining proposals, evidence, dependencies and next question separately. Ask one focused question at a time. Preserve both labs and all originals.

## Technical session

Own TECHNICAL-DECISIONS-v0.1.md. Review the [platform decision](PLATFORM-DIRECTION-v1.0.md). Start with the production engine and language. Challenge Godot 4.8 .NET and an independent C# simulation against the actual constraints. Resolve Windows and handheld targets, mobile commitment, simulation and rendering boundaries, data and saves, testing, toolchain and performance budgets. Flag gameplay policies that affect architecture for owner review. Finish with a decision table and measurable verification plan.

## Visual session

Own VISUAL-DECISIONS-v0.1.md. Start with the [visual lock](VISUAL-DIRECTION-v1.0.md), [asset specification](ASSET-SPECIFICATION-v0.2.md) and [corrected comparison](Trials/Cairo-01/Unreal-Departure-01/SunCheck01/Compare.html). Inspect the actual images. Identify the first visible gap between the Cairo prototype and approved target. Resolve art priorities, materials, lighting, weather, movement, aircraft readability and HUD hierarchy. Finish with a reference map and visual acceptance checklist at 1x and 2x.

## Coordination

Record proposed shared constraints in each session's notes, including scale, screen sizes, weather effects, traffic density and quality settings. Flag conflicting assumptions for owner resolution. Consolidate approved decisions into the next shared document revision after both reviews. Neither session approves the whole PRD. No production implementation, asset generation, purchases or installs during this review.