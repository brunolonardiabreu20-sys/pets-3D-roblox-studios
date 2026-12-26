# Does each pet hold up beside a popular game?

**At collection size, the four silhouettes are competitive.** On close inspection, Sorbet's tail and Cinder's coat transitions still show the limits of modeling with overlapping parts. These are visual judgments from Studio captures compared with published images. We do not know the reference models’ topology, cost or animation curves.

![Collection at desktop size](../media/collection.jpg)

## Briar · 23 parts

[Throw An Egg Into Space's Bunny index](https://throwaneggintospace.online/items/bunny/) shows a white blocky face and large pink-lined ears. Compare the rabbit at the lower left of the [Steal An Egg forest grid](https://files.bo3.gg/uploads/image/129265/image/webp-ecc9ae014701565dc116a024ea4a312d.webp). Briar's asymmetrical ears, white feet and dark eyes stay distinct on the card. The cotton tail was moved outward after the arm concealed it. The small crown tuft still merges at this size. **Comparable for first-glance recognition.**

![Briar](../media/briar.jpg)

## Sorbet · 32 parts

The [Steal An Egg lake grid](https://files.bo3.gg/uploads/image/129266/image/webp-1e468627a65c76d9f71f4a1f783a851c.webp) shows a long body and extended tail. The [Pet Simulator 99 axolotl art](https://ps99.biggamesapi.io/image/14968211984) emphasizes the gills with dark contours. See [the final egg in Update 41](https://www.biggames.io/post/pet-simulator-99-update-41). Sorbet has three gills on each side. Raising the fin and darkening the forehead spots helped the small pose, but the fin still overlaps the nearest gill when viewed straight on. **Comparable face, weaker full-body silhouette.** Try the spin control before choosing a catalog pose.

![Sorbet](../media/sorbet.jpg)

## Cinder · 38 parts

In [Steal An Egg's red panda index](https://www.game.guide/steal-an-egg/pets/red-panda), the pale ear rims and cheek tufts frame a broad face. [Adopt Me!'s red panda](https://www.playadopt.me/discover/pets/red-panda) has more continuous fur shapes. We brought out the pale ear edges and doubled the number of intervals in the curled tail from six to twelve. The alternating bands and brows read at card size. The tail still shows little ridges, and the round ears can suggest a bear if the tail is hidden. **Competitive on the card, behind on surface continuity.**

![Cinder](../media/cinder.jpg)

## Vesper · 29 parts

[Adopt Me!'s owl](https://www.playadopt.me/discover/pets/owl) uses a continuous pale face around two eyes. [Steal An Egg's Frostwing Owl](https://www.game.guide/steal-an-egg/pets/frostwing-owl) uses much sharper feather fans. Vesper's beak and gold eye rings remain prominent. A broader wing root and staggered cyan feathers replaced three raised lobes that looked like fingers. **Comparable face and wing readability in front view.** The far wing is still foreshortened during rotation.

![Vesper](../media/vesper.jpg)

## Egg and VFX

In the [Pet Simulator 99 spring update](https://www.biggames.io/post/pet-simulator-99-update-75), a burst has to frame several rewards. This single reveal keeps the 14 rays behind the face. Two colored caps separate at 0.86 s, the pet begins growing at 0.93 s, the landing phase starts at 1.45 s and the name appears at 1.75 s. These are authored times. The tiny final bounce continues until 1.88 s. Comparable center clarity for one animal. We did not test a multi-egg presentation.

Use [this Bunny hatch cue at 00:28](https://www.youtube.com/watch?v=FXX3bp5VOBc&t=28s) with the [egg guide](https://throw-an-egg-into-space-wiki.wiki/eggs) to compare the handoff into a pen. Also see [Steal An Egg at 00:52](https://www.youtube.com/watch?v=1nUrlwu662c&t=52s). The cues come from descriptions and guides, without frame-by-frame playback.

## Studio test log · December 25, 2026 ET

Open the place, start Play, select the **Server** command bar and run the check below.

```lua
print(require(game.ReplicatedStorage.Checks)())
```

Observed output on the packaged place

```text
PASS | parts 23, 32, 38, 29 | 16 hatches | 24 interruptions
```

The check builds each species, verifies mesh type, floor pivot, noncollision and blink restoration at 0.5×, 1× and 2.25×. It samples each reveal at synthetic 15, 30, 60 and 120 Hz and cancels at six points. These are timeline inputs, not measured frame rates.

The Play client cycled the four real-time reveals and giant models, toggled rotation and switched from hatch to index twelve times. Four models and 248 descendants remained inside Stage. Each desktop card reported 64 × 64 UI units. The static gallery also loaded in Edit with the expected part counts. Studio reported plugin icon warnings, with no errors from the demo scripts.

| iPhone 13 landscape simulation | After the camera adjustment |
| --- | --- |
| ![Mobile gallery](../media/mobile.jpg) | ![Mobile hatch](../media/mobileHatch.jpg) |

In the 844 × 390 preset the first layout let the ears touch the species line. A more distant camera now leaves a clear gap. A previous build using Ball parts also rendered detached round ears in Workspace. [Sphere SpecialMeshes](https://create.roblox.com/docs/reference/engine/classes/SpecialMesh) preserved our independent axis sizes. Desktop and phone simulations do not establish performance on a physical phone. Blind player recognition, crowded multiplayer pens, persistent inventory and competitor gameplay were outside this run.
