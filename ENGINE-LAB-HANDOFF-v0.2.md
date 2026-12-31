# Engine decision day | Ready for the user-led session
Planned 27 December 2026 · Dubai · [Resume](START-HERE-v1.3.md)

**[Certain] The shared kit exists.** Use [EngineKit](Trials/Cairo-01/EngineKit) for both passes. The earlier Kit, Kit-v2, Baseline and Frozen folders contain diagnostic revisions. Do not rescore those or rerun generation. All 42 entries in [verified.csv](Trials/Cairo-01/Reports/verified.csv), including 12 kit files, matched their recorded SHA-256 at checkpoint.

## First 30 minutes

1. [Likely] Check active GPU, power, disk, installed versions and whether either project now exists. Review the [QHD reference](Trials/Cairo-01/EngineKit/Reference.png), [reimport render](Trials/Cairo-01/EngineKit/Roundtrip.png) and [verified liveries](Trials/Cairo-01/EngineKit/Liveries.png). Check the manifest again before copying assets.
2. [Certain] The prior audit found Godot 4.8 Steam at C:\Games\Steam\steamapps\common\Godot Engine, Unreal 5.9.0 at C:\Users\maladl\Epic Games\UE_5.9, and Blender 5.3.1 on D:. The external RTX 5070 Ti Laptop GPU was driving QHD. Editor startup, adapter selection and packaging have not been tested.
3. [Likely] Briefly recap the comparison scope and confirm the user is ready for interactive project creation. Proposed isolated locations are Experiments/Godot and Experiments/Unreal under world-of-runways-design. Guide the user from an empty 3D project. Do not initialize over existing work. Copy the same assets into each project. Keep masters outside both import trees.

## Matched exercise

[Likely] Start with scale. Import [Cairo.glb](Trials/Cairo-01/EngineKit/Cairo.glb) with nodes preserved. Verify One_meter spans 1 m or 100 cm. Hide it after checking. NL204 and Sedan already exist in the scene. Use separate exports for replacement tests. If scale is wrong, undo the import and inspect unit conversion before adjusting individual geometry.

[Certain] [Source measurements](Trials/Cairo-01/EngineKit/measurements.json) use Blender XY ground, Z up, aircraft nose +X. Jet length 38 m, sedan 4.5 m. Use a straight-down orthographic camera centered at Blender (0, -25.92, 0). Width 740.11 m at 1x and 370.05 m at 2x. At native 2560 x 1440 expect about 131 and 16 pixels along jet and car lengths at 1x. Check heading, aircraft scale and shadow separation while changing altitude.

[Likely] Use [the same 60-second route](Trials/Cairo-01/EngineKit/scenario.json), including the +0.145 radian ground rotation. Record axis mapping. Test selection, movement, dynamic shadows, daylight, golden hour and night. Repeat a livery swap and independent user exercise in both editors. Check pavement overlap and material fidelity. Rain and night rain are paired stretch goals. Freehand routing and larger density checks can follow separately.

## Time and scoring

[Likely] Eight active hours including the 30-minute review, 3 hours Godot Forward+ and GDScript, 3 hours Unreal Blueprints, 45 minutes comparison and 45 minutes joint decision. Take lunch separately. Track setup and shader compilation separately. Use equal tuning time. Aim for 60 FPS on the same external GPU at native QHD. Where feasible capture three warmed 60-second packaged runs, average FPS and p99 frame time in ms. Keep editor data separate. Record caps, upscaling, AA, renderer, hardware and any missing evidence.

| Criterion | Weight | Godot | Unreal |
| --- | ---: | --- | --- |
| Release feasibility | 25% | Untested | Untested |
| Visual quality at gameplay scale | 20% | Untested | Untested |
| User learning | 15% | Untested | Untested |
| Iteration time | 15% | Untested | Untested |
| Runtime performance | 10% | Untested | Untested |
| AI workflow | 5% | Untested | Untested |
| Asset handling | 5% | Untested | Untested |
| Transferable skills | 5% | Untested | Untested |

[Likely] Score measured categories 1–10 with evidence. Leave missing categories unscored. Treat readability and responsiveness as gates. If both pass, favor the workflow the user can sustain. If inconclusive, isolate one deciding test. Keep both projects. A small scene cannot establish full-airport performance.