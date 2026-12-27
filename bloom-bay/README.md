# Bloom Bay

Five animated pets, each with a four-second performance and an egg that hints at the pet inside. Run the room in Roblox Studio, take the models into your own place or change the motion in Blender.

![Luma hatching in Studio](media/bloom.gif)

[Playable Studio place](BloomBay.rbxlx) · [Five static models](BloomBay.rbxmx) · [Blender scene](blender/BloomBay.blend) · [Full lineup](media/group.jpg) · [Phone preview](media/phone.jpg)

## Play the showcase

Download the repository using **Code → Download ZIP** and extract it. Open **bloom-bay/BloomBay.rbxlx** in Roblox Studio. Use **Play** to start the client camera. The five models in **Workspace → BloomBay** are an Edit preview. During Play the room replaces them with animated copies.

Choose a portrait to hatch that pet. **Hatch** replays the reveal. **Group** shows all five, **Solo** brings the selected one forward, **Turn** rotates the pets and **Pause** freezes the motion. Watch the paws when Biscuit lands, then turn sideways to see the wing and tail timing on Luma.

| Portrait from Studio | Pet and part count | What to watch |
| --- | --- | --- |
| [![Pip](media/pip.jpg)](media/pip.jpg) | 1 · Pip, elephant · 59 | The ears follow the steps. A curl travels along ten trunk segments. |
| [![Miso](media/miso.jpg)](media/miso.jpg) | 2 · Miso, garden snail · 84 | The sole glides on the ground while the citrus shell rocks and the feelers sway. |
| [![Tack](media/tack.jpg)](media/tack.jpg) | 3 · Tack, reef crab · 49 | Eight feet alternate with short planted holds. The pincers snap twice. |
| [![Luma](media/luma.jpg)](media/luma.jpg) | 4 · Luma, star dragon · 48 | The wings push down as the body rises. The tail follows in a wave. |
| [![Biscuit](media/biscuit.jpg)](media/biscuit.jpg) | 5 · Biscuit, corgi · 44 | The puppy trots, crouches, springs up and absorbs the landing. |

## Use one animated pet

Copy [BloomPets](src/BloomPets.luau) into **ReplicatedStorage** as a ModuleScript named **BloomPets**. Try this LocalScript in StarterPlayerScripts. Move the origin to a visible patch of ground in your place. In a place exported from Blender, copy BloomPets **with** its four child clip modules.

```lua
local RunService = game:GetService("RunService")
local Pets = require(game.ReplicatedStorage:WaitForChild("BloomPets"))
local pet, draw = Pets.new(5, workspace)
local origin = CFrame.new(0, 0, 0)
local seconds = 0
local connection = RunService.PreRender:Connect(function(dt)
    seconds += dt
    draw(seconds, origin, 1)
end)
pet.Destroying:Once(function()
    connection:Disconnect()
end)
```

Local +Z points through the nose. For a target along a CFrame's LookVector, rotate the origin another 180° around Y. The origin is at the floor. The third argument is a uniform scale. For a still portrait, parent to a ViewportFrame, provide a camera and call `draw` just once. [Room.client](src/Room.client.luau) does this for each card.

All parts are anchored with collision, touch, shadow casting and spatial queries off. The loops perform in place. A following system must move the origin and match travel speed to the stride. For lots of pets, reuse instances, animate visible pets locally, share one update connection and measure on the intended hardware. Even a static card uses real geometry here.

For scenery alone, insert **BloomBay.rbxmx** from file. It contains no scripts. Keep [Stage](src/Stage.server.luau), [Lagoon](src/Lagoon.luau) and the room script in the demo. They disable avatar spawning, change the local lighting and take over the camera. [Bud](src/Bud.luau) shows an already chosen reward. Only the game server should decide and save an actual reward.

## Learn and edit

- [Five Blender tutorials with timestamps](docs/tutorials.md) connects motion ideas to the exact pet controls.
- [How the five compare with egg-game art](docs/comparisons.md) includes specific weak spots to check at card size.
- [Blender round trip](docs/blender.md) covers editing, exporting a new place and regenerating snapshots from Studio.
- [Test results and repeatable checks](docs/verification.md) covers foot contact, loop closure, the phone simulator, interrupted hatches and Blender alignment.

After a Luau change, save any Studio-only work separately, close the place and run `pwsh -File ./build.ps1` from this folder. The build overwrites BloomBay.rbxlx using the five files in [src](src/) and the current static gallery. Updating the motion or shapes in Luau does not update the separate Blender and Edit snapshots until you regenerate them.

[Back to all nine pets](../README.md)
