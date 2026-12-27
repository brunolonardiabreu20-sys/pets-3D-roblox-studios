# Edit a pet in Blender and play the result in Studio

Open [BloomBay.blend](../blender/BloomBay.blend) in Blender 5.2.2. Save a working copy as **Edited.blend** beside it. Start playback with Space. If you see the full lineup, select a pet in the Outliner and use Frame Selected to work closer. Enable overlays to see the control axes.

## Try a small edit

1. Open the **Luma** collection and select the empty named `CTRL Luma | Head`. Use the Dope Sheet or Graph Editor to inspect the location keys. Each pet has one action with a slot per moving group.
2. Make a small vertical head accent. Leave frames 37 and 61 unchanged. At frame 49, move the control up about 0.04 along Blender Z and key its location. Keys are dense, so shape a smooth rise and fall across the neighboring keys as well. One edited key alone lasts about 42 milliseconds.
3. Scrub through the motion. The head carries its face and horns. Wings, tail links and other controls sit directly under the pet root. To raise the **whole** pet, offset every control in that collection together. Moving the root only repositions the Blender preview.
4. Preserve the **1–96** playback range at **24 fps**. Frame 97 closes the loop and must match frame 1. If you edit the opening pose, update frame 97 as well. Compare motion on either side of the seam.
5. Save Edited.blend. From the [blender folder](../blender/) run the following in a terminal with Blender on your path.

```sh
blender -b Edited.blend --python-exit-code 1 -P to_studio.py -- ../Edited.rbxlx
```

Open **Edited.rbxlx** in Studio and press **Play**. The Edit gallery remains a static snapshot. Choose a new file name for each export. [The exporter](../blender/to_studio.py) reads the original place and the matching take. It puts four clip modules under BloomPets in the new copy. Keep all four with the module when reusing it.

**Scope.** This is a rigid-part animation workflow. Each CTRL object moves its child parts together. It transfers positions and rotations. Editing vertices, materials, mesh objects or the lineup roots won't change the Studio models. Keep the existing hierarchy and names. Scaling, mirroring, shearing or leaving the loop open fails validation. The camera and lights stay in Blender. There is no live sync or external animation ID.

## How the files fit together

- [BloomPets.luau](../src/BloomPets.luau) defines the original geometry and procedural motion in Studio. A part carries a size, color, local CFrame and group name. World pose is origin × group × local, with a uniform scale applied inside the origin.
- [take.json](../blender/take.json) is one snapshot at 24 fps with a closing sample. Each CFrame starts with XYZ then stores the nine rotation entries in row order. A stud maps to one Blender unit. The axis change is (x, y, z) → (x, −z, y). Front is +Z in Studio and −Y in Blender.
- [bake_pets.py](../blender/bake_pets.py) creates ellipsoids, reuses matching meshes, converts material colors to linear space and makes neighboring quaternion keys compatible. Controls have linear keys. An exported place interpolates adjacent CFrames, including the interval from frame 96 back to frame 1. The original procedural model computes motion continuously, so in-between poses can differ.
- [check_pets.py](../blender/check_pets.py) compares a bake with its **source** take. Run it before intentional animation edits. The comparator expects the original poses.

## Regenerate after a Luau change

Back up edits first. The PowerShell build replaces the packed place. The gallery builder replaces the static model file.

1. Update the files in **src**. In **bloom-bay** run `pwsh -File ./build.ps1`. Open the rebuilt place in Studio.
2. In Edit, run [sample.luau](../blender/sample.luau) in the command bar. It places numbered StringValues in ServerStorage → BloomBayExport. Save a separate local XML place as **Sample.rbxlx**. You can also save just that folder as **Sample.rbxmx**. Keep this temporary data out of your game.
3. From **bloom-bay/blender**, run the extraction and bake below. Use new output filenames.

```sh
python read_take.py ../Sample.rbxlx NewTake.json
blender -b -t 3 --factory-startup --python-exit-code 1 -P bake_pets.py -- NewTake.json NewPets.blend
blender -b -t 3 --factory-startup NewPets.blend --python-exit-code 1 -P check_pets.py -- NewTake.json
```

4. After checking the bake, replace **take.json** and **BloomBay.blend** together in your working copy. Close the place, run `python pack_models.py` from the blender folder, then `pwsh -File ../build.ps1`. Reopen the result and [repeat the Studio checks](verification.md).

The two standalone Python utilities use only the standard library. The other scripts run inside Blender. The fixed five-pet export assumes the original names, order, duration and sample rate.
