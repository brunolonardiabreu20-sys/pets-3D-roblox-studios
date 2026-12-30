# Wildcards

Read the [creature modeling study](CreatureStudy.html) for nine video references, the [silhouette comparison](media/Silhouettes.jpg) and the [Quartz wing test](media/WingTest.jpg). The optional [Studio test script](ShapeCheck.luau) displays temporary copies in Play.

[Open the gallery](Wildcards.rbxlx) in Roblox Studio and press **Play**. **All** shows scaled copies on five plinths. Choose a name to see that model at its authored size with its own moving camera. **Pause** freezes the camera and the motion. **Resume** starts them again.

![Five native Studio models on a lavender set](media/All.jpg)

| Close-up | Standalone model | BaseParts | Look for in Play |
| --- | --- | ---: | --- |
| [Miso](media/Miso.jpg) | [Red panda chef](models/Miso.rbxmx) | 253 | The head tilts and the striped tail sways while steam rises from the ramen. |
| [Captain](media/Captain.jpg) | [Pirate octopus](models/Captain.rbxmx) | 548 | One arm waves while the other lifts a spyglass. |
| [Turbo](media/Turbo.jpg) | [Duck racer](models/Turbo.rbxmx) | 236 | Four wheels spin on independent axles and the duck looks through a turn. |
| [Bonsai](media/Bonsai.jpg) | [Shrine turtle](models/Bonsai.rbxmx) | 349 | The front flippers paddle, the cherry tree sways and drops bounce at the waterfall. |
| [Quartz](media/Quartz.jpg) | [Crystal dragon](models/Quartz.rbxmx) | 528 | Two wings open from the shoulders, the head tracks and the tail swings. |

## Reuse a character

Insert a file from [models](models/) into a test place, or copy the corresponding model from `Workspace.WildcardLab` in Edit mode. These are anchored, editable display pieces with +Z forward, +Y up and a ground pivot. The .rbxmx files contain no scripts. Collision, touch and query are disabled. Add your own gameplay hitboxes, controller and lower-detail versions as needed. The kart is a display model.

The gallery keeps the animation in [Showroom.client.luau](Showroom.client.luau) and group staging in its child ModuleScript [Lineup](Lineup.luau). In Play the gallery takes control of the camera and suppresses character spawning. Keep these gallery scripts in this separate place. Moving subassemblies use explicit model pivots. For example, with a copy of Quartz in Workspace, try this once in the Studio command bar to raise its right-side wing.

```luau
local wing = workspace.Quartz.EastWing
wing:PivotTo(wing:GetPivot() * CFrame.Angles(0, 0, math.rad(12)))
```

## Builders and checks

To rebuild a character from code, make sibling ModuleScripts named `Geometry`, `Craft` and the character name under ServerStorage in a blank test place. Paste in [Geometry](../tools/Geometry.luau), [Craft](Craft.luau) and the matching builder. For example, run `local m = require(game.ServerStorage.Miso)() m.Parent = workspace` once.

Run `python Wildcards/verify.py` from the project root. It compares each export with the corresponding model in the gallery, including part flags, nested transforms and ground pivots. For an updated gallery, save a separate XML copy of the included place after editing the models at their existing 120-stud intervals. Run `python Wildcards/pack.py path/to/edited.rbxlx fresh-directory`, then `python Wildcards/verify.py fresh-directory`. The packer expects the gallery's stage, lab and Pearl lighting effect and reads the two viewer sources from this folder.

The local desktop Play check covered five close-ups, the group view, moving assemblies, pause and resume. Screenshots came from Studio. No mobile hardware, multiplayer, gameplay physics or large pet crowds were tested. There are 1,914 parts across the five models, excluding the stage and the additional scaled copies created on the client.
