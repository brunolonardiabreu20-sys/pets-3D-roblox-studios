# Choosing and adapting a pet for a game

Start by deciding where players will see the animal. For a pet that follows a player through a busy area, test the silhouette beside several other pets. For a hatch reveal, spend detail on the face and the moment the shell opens.

| Game need | A useful starting point | First check in the new game |
| --- | --- | --- |
| Many small followers | [Bristle](../Prism/models/Bristle.rbxmx), 30 native parts | Shrink the camera view until the cheek marks vanish. The face should still separate from the ten spines. Test several copies together. |
| Two expressions on one pet | [Cinder](../Prism/blend/Cinder.blend) · [Pose comparison](../Prism/SHOTS.md#2-cinder) | Keep the body still. Change the ears, eyelids and tail. If the expression is unclear, try a stronger ear angle before adding eye detail. |
| An evolving or equippable pet | [Cabana](../Prism/blend/Cabana.blend) · [Rime](../Prism/blend/Rime.blend) | Remove the hut or armor and inspect the animal from behind. Give detachable pieces separate pivots. Check the jaw at maximum turn. |
| A hatch with a surprise | [Munch](../Prism/SHOTS.md#4-munch) · [Hatch](../Prism/SHOTS.md#15-hatch) | Scrub slowly through the reveal. Check both sides of the midpoint for clipping. For a playable egg sequence, see [Bloom Bay](../bloom-bay/README.md) and [Tidepool](../README.md#tidepool). |
| An articulated creature | [Geode](../Prism/SHOTS.md#7-geode) · [Tempo](../Prism/SHOTS.md#8-tempo) | Check the clearance between tail and pincers through the curl. Verify that the folding wing stays seated in its socket. |
| A readable boss | [Tempest](../Prism/SHOTS.md#11-tempest) · [Caldera](../Prism/SHOTS.md#12-caldera) | Offset heads vertically to keep eyes visible. At the end of a heavy movement, check both fists and feet against the floor. |
| A moving shop or island | [Tonic](../Prism/SHOTS.md#9-tonic) · [Atoll](../Prism/SHOTS.md#13-atoll) | Keep interactions stable as the model moves. Tonic’s counter stays at 2.93 studs beside a five-stud figure. Test a real player’s reach in the destination game. |
| A high-rarity silhouette | [Halo](../Prism/SHOTS.md#14-halo) · [Folio](../Prism/SHOTS.md#3-folio) | Count all nine tips from behind the fox. Check the owl’s folded feathers from above and behind, including the player’s normal camera height. |

## What changed after testing

| Closed | Halfway | Open |
| --- | --- | --- |
| ![Dragon egg](../Prism/media/Hatch-egg.jpg) | ![Detached shell panels in flight](../Prism/media/Hatch-half.jpg) | ![Dragon with reassembled wings](../Prism/media/Hatch-dragon.jpg) |

- **Dragon egg.** The rising paws touched two panels after the halfway pose. Shifting the panel arcs sideways and adjusting the apex seams fixed it. [The intersection test](../Prism/check_hatch.py) checks 49 frames, including the endpoints. Designed armor attachments and the telescoping neck remain in contact.
- **Mimic chest.** The teeth cleared the box, but the upper liner crossed the rear wall. Shortening the liner left the teeth hidden when closed. The lid opens 100° and the minimum sampled tooth gap was 0.119 studs. [Repeat the lid and hut checks](../Prism/check_lid.py).
- **Saber-tooth tiger.** Compare [profile](../Prism/media/Onyx-black50.jpg) and [front](../Prism/media/Onyx-black120.jpg). The saber teeth merge with the forelegs from the front. On a future variant, move the paws outward or offset the teeth and repeat both tests. This is an open improvement.
- **Kart.** Square tire corners cut into the floor when the whole wheel rotated. [Turbo](../Facets/Turbo.luau) keeps the tread planted and spins the inset hubs in the gallery. A moving vehicle would need a separate running gear design.

## Choose a shape language

The [rounded Wildcards](../Wildcards/README.md) and [angular Facets](../Facets/README.md) sets put the same five characters through two different builds. The angular set uses blocks and triangular wedges right down to eyes and jewelry. It is the starting point for this series. Inspect the [side-by-side Studio shots](../Facets/README.md#compare-the-studio-captures) before choosing.

| Character | Rounded parts | Angular parts | Detail to preserve |
| --- | ---: | ---: | --- |
| Miso | 253 | 194 | Steam, bowl and striped tail |
| Captain | 548 | 224 | Hat brim, eyepatch and spyglass |
| Turbo | 236 | 248 | Bill, goggles and racing number |
| Bonsai | 349 | 235 | Shrine, tree and waterfall |
| Quartz | 528 | 351 | Separation between wing and horn |

The total drops from 1,914 to 1,252 parts, but Turbo grows by 12. Count a proposed model before assuming a simpler shape makes it cheaper. Use the [silhouette sheet](../Wildcards/media/Silhouettes.jpg), [wing test](../Wildcards/media/WingTest.jpg) and [linked modeling study](../Wildcards/CreatureStudy.html) when refining forms. The study is an offline HTML file with external video links.

## Move a study into a game

1. **Copy the asset.** Extract the repository ZIP, insert a single file from [Prism/models](../Prism/models/) in a test place and save the adaptation separately. The models use a ground pivot, +Y up and +Z forward. In Blender the front points toward −Y.
2. **Keep the rig.** Preserve child model names and pivots. For the pose math, see `bind` and `pose` in the [viewer](../Prism/Viewer.client.luau) and the corresponding entry in [catalog.json](../Prism/catalog.json). The viewer is a scene controller that takes over the camera. The gallery place also disables player spawning. Copy only the pieces your game needs.
3. **Choose a source of truth.** Edit a copy of the Blender scene for manual art. For repeatable native Roblox exports, change the Python builder and regenerate in a separate checkout. The exporter reads generated objects at frame 1. It does not import arbitrary changes from an edited blend.
4. **Test actual use.** The standalone art is anchored and has no scripts, collision, touch or spatial queries. Add a separate gameplay hitbox if required. Validate following, spawning, hiding and cleanup in the game. Use the [ownership checklist](integration.md) for a real egg reward.
5. **Record evidence.** Compare a close detail at 5 studs, the expression at 20 and the silhouette at 50. Keep the same pose between shots. Add a black silhouette, a rear view and motion extremes as needed. The [measurements](../Prism/evidence.json) and [Studio checks](../Prism/StudioChecks.luau) document the current desktop tests. Recheck performance on the target hardware and with a realistic crowd before setting a production budget.

## Find the builder

| File | Models |
| --- | --- |
| [easy.py](../Prism/easy.py) | 01–05 · hedgehog, lava fox, owl, chest, crab |
| [beasts.py](../Prism/beasts.py) | 06–08 and 10 · tiger, scorpion, hummingbird, rhino |
| [machines.py](../Prism/machines.py) | 09 and 15 · potion shop, dragon egg |
| [legend.py](../Prism/legend.py) | 11–14 · hydra, gorilla, whale, nine-tailed fox |
| [make.py](../Prism/make.py) and [assemble.py](../Prism/assemble.py) | Shared shape helpers, keyed pivots and native Roblox export |
| [Geometry.luau](../tools/Geometry.luau) | Shared geometry for Facets and Wildcards |

[Rebuild and verification commands](../Prism/README.md#rebuild-in-a-separate-working-copy) · [All 73 Studio photos](../Prism/SHOTS.md)
