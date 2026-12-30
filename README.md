# Roblox pet lab

Use this library to build pets, stage egg hatches and check how a model reads at gameplay distance. Start with the [game development guide](docs/modeling.md) to find an example for your next build.

## Prism · 15 Blender studies

[Open the model catalog](Prism/README.md) · [Compare 73 Studio shots](Prism/SHOTS.md) · [Watch the 52-second tour](Prism/Studio-tour.mp4) · [Get the Studio place](Prism/Prism.rbxlx)

![The fifteen Blender builds, from the cactus hedgehog to a transforming dragon egg](Prism/Prism.png)

Each study has an editable [Blender scene](Prism/blend/), a [script-free Roblox model](Prism/models/) and a pose test in the local gallery. Download this repository with **Code → Download ZIP**, extract it, open **Prism/Prism.rbxlx** and press **Play**. Select **15** and switch between **A**, **Half** and **B** to see the shell become wings, armor and a tail.

## Compare two modeling styles

The same five characters appear in two sets. [Compare them side by side](Facets/README.md#compare-the-studio-captures) or see the [silhouette test](Wildcards/media/Silhouettes.jpg).

| [Wildcards · rounded](Wildcards/README.md) | [Facets · blocks and wedges](Facets/README.md) |
| --- | --- |
| ![Rounded set](Wildcards/media/All.jpg) | ![Angular set](Facets/media/All.jpg) |

## Bloom Bay

[Bloom Bay](bloom-bay/README.md) includes five pets, editable Blender animation and a flower island hatch room.

![Pip, Miso, Tack, Luma and Biscuit on their islands in Roblox Studio](bloom-bay/media/group.jpg)

[Open Bloom Bay in Studio](bloom-bay/BloomBay.rbxlx) · [Get the Blender file](bloom-bay/blender/BloomBay.blend) · [Watch the preview](bloom-bay/media/bloom.gif) · [Learn from the five tutorials](bloom-bay/docs/tutorials.md)

## Tidepool

Four original animals, one egg and a playable review room. Check the same pet as a hatch reward, a tiny collection card and a giant. Everything is built from editable Roblox parts and Luau.

![Four egg reveals and the field guide recorded in Studio](media/hatch.gif)

[Full-size collection screenshot](media/collection.jpg) · [Visual comparison for every pet](docs/review.md)

### Start Tidepool in Studio

1. Download this repository with **Code → Download ZIP**, extract it and open [HatchLab.rbxlx](HatchLab.rbxlx) in Roblox Studio.
2. In Edit, expand **Workspace → Tidepool** to inspect the models. Press **Play** to see the first hatch. The demo uses a client camera, so use Play instead of Run.
3. Select **Next** to hatch another species. **Hatch** repeats the current reveal. **Spin** rotates the models, **Index** compares all four and **Giant** shows the selected pet at 2.25× with a wider camera. With reduced motion enabled, **Turn** steps through angles.

| Closed shell | Reveal | Giant |
| --- | --- | --- |
| ![Egg](media/egg.jpg) | ![Briar emerging](media/reveal.jpg) | ![Giant owl](media/giant.jpg) |

### Take the Tidepool pets into another place

For static art, insert [Tidepool.rbxmx](Tidepool.rbxmx) from file into Workspace. It contains the four models and no scripts. For reusable animated copies, copy only [Critters](src/Critters.luau) as a ModuleScript to ReplicatedStorage. The following example creates a display model with its feet at the origin.

```lua
local Critters = require(game.ReplicatedStorage.Critters)
local pet, blink = Critters.build(3)
pet:PivotTo(CFrame.new(0, 0, 0))
pet.Parent = workspace
blink(true)
task.wait(0.1)
blink(false)
```

The models face local +Z. They are anchored and have collision, touch and spatial queries disabled. For an interactive hit area, add a separate proxy. The demo disables character spawning, replaces the camera and sets local lighting. Keep those scene scripts in the demo place.

## Read the evidence

- [Pet by pet comparison and test results](docs/review.md) pairs every model with same-species game art and records weaknesses.
- [Five egg games and a YouTube viewing guide](docs/pets.md) starts with **Steal An Egg** and **Throw An Egg Into Space**. [Two more case studies](docs/extra-pets.md) cover shell patterns and expressions.
- [Three design briefs](docs/design.md), [mesh production research](docs/mesh.md) and [inventory integration checklist](docs/integration.md) are optional next steps. The demo cycles through known results and makes no inventory grants.

## Tidepool source map

| File | What to change |
| --- | --- |
| [Critters](src/Critters.luau) | Shapes, face placement, palette, blink and pivot |
| [Hatch](src/Hatch.luau) | Timing, shell motion, rays and cleanup |
| [Showcase](src/Showcase.client.luau) | Selection, stage, icons and modes |
| [Canvas](src/Canvas.luau) | Camera fit and controls |
| [Stage](src/Stage.server.luau) | Standalone place setup |
| [Checks](src/Checks.luau) | Repeatable checks in Play |

Run `pwsh -File ./build.ps1` with PowerShell 7 to repack the Luau sources and the static gallery into the place after editing. Close the place first and preserve any Studio-only edits. The build overwrites the place. The static gallery is an independent snapshot of the four models, so changing the Luau builder alone changes Play only.

All third-party examples are linked for comparison. The included screenshots show this project's own Studio tests.
