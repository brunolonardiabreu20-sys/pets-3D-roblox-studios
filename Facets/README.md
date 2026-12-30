# Facets

Five Wildcards pets rebuilt with square faces, stepped shapes and wedge facets. Even the eye highlights, tentacle suckers, ramen toppings and tire hubs use flat faces.

[Open Facets.rbxlx](Facets.rbxlx) in Roblox Studio. Press **Play**, select a pet, then use **Pause** to inspect the pose. **All** shows the five together at display scale. The individual views use each pet’s original build size.

![Square and triangular versions of Bonsai, Quartz, Captain, Turbo and Miso in Studio](media/All.jpg)

## Editable Studio models

| Model | Blocks | Wedges | Total | Motion in the gallery |
| --- | ---: | ---: | ---: | --- |
| [Miso](models/Miso.rbxmx) | 130 | 64 | 194 | The red panda tips a square ramen bowl as steam rises and its striped tail moves. |
| [Captain](models/Captain.rbxmx) | 164 | 60 | 224 | The octopus waves one arm and aims its square spyglass with another. |
| [Turbo](models/Turbo.rbxmx) | 212 | 36 | 248 | The duck turns its head. Diamond hubs rotate inside fixed tires to keep the flat treads on the floor. |
| [Bonsai](models/Bonsai.rbxmx) | 197 | 38 | 235 | The flippers paddle as the cherry tree sways and the waterfall splashes. |
| [Quartz](models/Quartz.rbxmx) | 111 | 240 | 351 | Wing panels fold from the shoulders and the crystal tail sweeps behind the feet. |
| **All five** | **814** | **438** | **1,252** | |

To reuse one, stop Play and copy the named model from **Workspace → FacetLab**, or insert the corresponding `.rbxmx` into your place. Each standalone model has a ground-center pivot, faces +Z and uses only editable blocks and wedges. Its parts are anchored with collision, touch and queries off. These are display models. The camera and poses live in [Showroom](Showroom.client.luau) and [Lineup](Lineup.luau). No plugin or scripts are required to display a standalone model.

## Compare the Studio captures

Open a picture at full size to check the silhouettes. The two sets use slightly different camera framing to fit the new shapes.

| Wildcards · original | Facets · angular |
| --- | --- |
| [![All original](../Wildcards/media/All.jpg)](../Wildcards/media/All.jpg) | [![All with blocks and wedges](media/All.jpg)](media/All.jpg) |
| [![Miso original](../Wildcards/media/Miso.jpg)](../Wildcards/media/Miso.jpg) | [![Miso with blocks and wedges](media/Miso.jpg)](media/Miso.jpg) |
| [![Captain original](../Wildcards/media/Captain.jpg)](../Wildcards/media/Captain.jpg) | [![Captain with blocks and wedges](media/Captain.jpg)](media/Captain.jpg) |
| [![Turbo original](../Wildcards/media/Turbo.jpg)](../Wildcards/media/Turbo.jpg) | [![Turbo with blocks and wedges](media/Turbo.jpg)](media/Turbo.jpg) |
| [![Bonsai original](../Wildcards/media/Bonsai.jpg)](../Wildcards/media/Bonsai.jpg) | [![Bonsai with blocks and wedges](media/Bonsai.jpg)](media/Bonsai.jpg) |
| [![Quartz original](../Wildcards/media/Quartz.jpg)](../Wildcards/media/Quartz.jpg) | [![Quartz with blocks and wedges](media/Quartz.jpg)](media/Quartz.jpg) |

## Rebuild and check

1. In a separate Studio test place, load [Geometry](../tools/Geometry.luau), [Craft](Craft.luau) and the five pet files as sibling ModuleScripts under ServerStorage. Use the file stems as instance names. Each builder returns a function that produces an unparented Model.
2. For example, run this in the Edit command bar to create a new dragon.

```luau
local quartz = require(game.ServerStorage.Quartz)()
quartz:PivotTo(CFrame.new(0, 0, 0))
quartz.Parent = workspace
```

3. To repack the supplied gallery, work on a separate copy of Facets.rbxlx in Edit. Preserve StudioSweep, the camera, the Pearl lighting effect and the FacetLab folder. Replace just the model being rebuilt. Place Miso, Captain, Turbo, Bonsai and Quartz at X = 0, 120, 240, 360 and 480 respectively with Y and Z at zero. Preserve the nested model names and pivots used in Showroom. Save the copy as Lab.rbxlx.
4. From this directory, run `python pack.py Lab.rbxlx Review` with a new output directory, then `python verify.py Review`. To check the files shipped here, run `python verify.py` without arguments. The verifier compares the standalone and gallery hierarchies, positions, rotations, shapes and collision flags.

Desktop Studio checks covered all six camera views, Pause and Resume, and ground contact at 145 sampled poses. At a 1243 × 644 logical viewport, all six shots kept the geometry inside the frame and above the controls across 46 samples per view. Physical devices, gameplay physics and large companion crowds were outside this test.
