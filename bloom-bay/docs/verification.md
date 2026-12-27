# What passed in the local build

The test used a new Roblox Studio place on Windows and Blender 5.2.2. These are measurements of the included Bloom Bay files. They do not measure other games.

## Repeat in Studio

1. Open [BloomBay.rbxlx](../BloomBay.rbxlx) in Studio. In Edit run [check_gallery.luau](../check_gallery.luau) in the command bar. It compares all 284 static parts with the generated models. It checks transform components, shape, size, material, color, physics flags and the absence of scripts in the gallery. The largest absolute CFrame component difference was 0.0000012.
2. Press Play. Once the dock appears, run [check_studio.luau](../check_studio.luau) in the **Client** command bar. Leave the controls alone during the test. It prints the results and returns to the group view. The same test passed on desktop and in the iPhone 13 landscape simulator.
3. Watch a whole cycle at normal speed, then pause and turn the pets. Check ears, feet and wing tips from the side. To inspect a precise time, run the following on the Client. This selects Biscuit and freezes the crouch just before takeoff.

```lua
local control = game.Players.LocalPlayer.PlayerGui.BloomBay.Control
control:Fire("Solo", 5)
control:Fire("Seek", 44/24)
```

Each pet was sampled from 0 to 4 seconds inclusive at 24 fps. **Floor clearance** is the height of the lowest point on any rotated ellipsoid at that instant. For semi-axes a, b, c, project each local axis onto world up, multiply by its semi-axis and take the length of those three values. Subtract that length from center height. This accounts for tilt. **Step** is the greatest translation of any group origin between adjacent samples in studs. It helps flag sudden jumps.

| Pet | Clearance range, studs | Max step | Loop component difference at 4 s |
| --- | ---: | ---: | ---: |
| Pip | 0 – 0 | 0.0781 | 0 |
| Miso | 0 – 0 | 0.0499 | 0 |
| Tack | 0 – 0 | 0.2381 | 0 |
| Luma | 0.1869 – 0.9631 | 0.1963 | 0 |
| Biscuit | 0 – 0.7486 | 0.3148 | 0 |

The test checks the egg alone at 0.52 s, the pet and shell together at 1.04 s and full size with no shell at 1.72 s. It checks pause, a quarter-turn, resume and ten switches from hatching back to the group. Each interruption left one cast containing all five pets and no shell. These are control-event checks. The simulator showed a 749 × 388 viewport with approximately 78 × 64 action buttons. [See the landscape capture](../media/phone.jpg).

## What changed during review

- The layered shell on Miso showed a jagged color seam. Using one orange shell and a separate cream spiral removed the competing surfaces.
- Pip’s high trunk curl hid one eye. Lowering the curl kept both eyes visible.
- The label covered Luma during the jump out of the egg. Hiding it until the reveal finishes and increasing the camera height for the two tallest poses fixed the overlap. [See the reveal](../media/reveal.jpg).
- Biscuit’s chest marking dipped 0.0458 stud under the platform at 1.833 s. Moving it up and shortening it left 0.0318 stud of clearance at its lowest sampled pose. The feet still touch down.

## Blender and export

Five actions drive 61 group controls and 284 visible objects. 97 samples × 284 parts gave **27,548 pose comparisons**. The maximum positional error was 0.0000018 stud. The largest matrix difference at the closing key was below 0.00000024. Mesh review at the starting pose flagged Luma's intentional hover. The Studio snapshot extraction from an XML place passed the same Blender comparison.

A fresh Blender-to-Studio export matched all 5,856 group transforms across the 96 playback frames within 0.00000071 per component. For a separate test copy, all 14 Luma controls rose by 0.25 at frame 49, tapering to zero at frames 37 and 61. At 2 s the rendered Studio body moved from Y 1.603562 to 1.853562. The edited place also passed the client checks. The supplied original keeps the earlier height.

A closed seam alone does not guarantee good motion. The review also used live turns, stills and a recording of the hatch sequence. These tests cover the standalone showcase. Physical phones, portrait layout, multiplayer, large pet crowds, networking and inventory persistence are outside the tested scope.
