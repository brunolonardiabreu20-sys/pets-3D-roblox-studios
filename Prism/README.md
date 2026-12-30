# Prism · Fifteen Blender studies

[Browse 73 Studio screenshots](SHOTS.md) · [Studio tour](Studio-tour.mp4) · [Studio place](Prism.rbxlx) · [Game development guide](../docs/modeling.md)

Use **Download raw file** on a model, blend or video page to save it locally. For the interactive photo index, extract the repository ZIP and open [index.html](index.html) in a browser. Keep the media folder next to it.

![Five models per row, in challenge order from left to right](Prism.png)

## Try the poses

In Studio, open the local place and press **Play**. Choose 01 through 15. **A**, **Half** and **B** stop at the beginning, middle or end of a movement. **Play** resumes the loop. **Turn** steps around the subject. Use the context button beside B for a challenge view, such as a black silhouette or the removable armor. Use a distance button to leave the challenge view. The 5 stud lens frames a close detail, so some models intentionally extend past the edges. The 20 and 50 stud lenses share the same focus point. Distances are measured from camera to focus.

In Blender 5.2, open any source below. Use the solid viewport with material colors. Toggle overlays to edit the named empty objects that control motion. Scrub to frame **1** for the start, **25** for halfway and **49** for the end. Play frames 1–96 at 24 fps for the loop. The matching key at frame 97 closes the cycle. Each file has its own collection with a ground origin. One Blender unit represents one stud here. The Blender forward direction is −Y and the Studio forward direction is +Z.

In Studio Edit, insert a standalone model file or copy one from **Workspace → Roster**. The model files contain only anchored native blocks, wedges and models with named pivots. They use no plug-in, scripts or uploaded assets. Motion runs in the supplied gallery. Collision, touch and queries are off. These are articulated display studies. The gorilla and shop demonstrate changes of stance in place.

## Sources and results

| # | Blender source | Studio model | Parts | Triangles | What to check |
|---:|---|---|---:|---:|---|
| 1 | [Bristle](blend/Bristle.blend) | [Cactus hedgehog](models/Bristle.rbxmx) | 30 | 320 | Ten wedge spines frame a pale face. At 30 studs the muzzle, ears and flower still separate. The little cheek marks fade at 50. |
| 2 | [Cinder](blend/Cinder.blend) | [Lava fox](models/Cinder.rbxmx) | 160 | 1576 | Only the ears, eyelids and flame tail move. Compare the unchanged position of the paws and muzzle in both shots. |
| 3 | [Folio](blend/Folio.blend) | [Origami owl](models/Folio.rbxmx) | 173 | 1540 | Long blue feathers and short teal folds keep the wings distinct. The back view shows the fold pattern most clearly. |
| 4 | [Munch](blend/Munch.blend) | [Mimic chest](models/Munch.rbxmx) | 173 | 1860 | The teeth hide inside the closed rim. At the nearest sampled point, at least 0.119 studs separate a tooth from the stationary chest. |
| 5 | [Cabana](blend/Cabana.blend) | [Beach hut crab](models/Cabana.rbxmx) | 192 | 2064 | The hut lifts clear of the claws and lands beside the crab. The ridged shell under it is complete. |
| 6 | [Onyx](blend/Onyx.blend) | [Saber-tooth tiger](models/Onyx.rbxmx) | 211 | 2044 | The low head and heavy shoulders read best from the side. From the front the ivory fangs merge with the forelegs in silhouette. |
| 7 | [Geode](blend/Geode.blend) | [Crystal scorpion](models/Geode.rbxmx) | 181 | 1860 | The five tail sections fold forward together. The smallest separating gap measured against either claw was 1.149 studs. |
| 8 | [Tempo](blend/Tempo.blend) | [Clockwork hummingbird](models/Tempo.rbxmx) | 186 | 1848 | Both wing roots stay inside their bearings. The shortest measured inset was 0.198 studs. The clock remains visible with either wing pose. |
| 9 | [Tonic](blend/Tonic.blend) | [Walking potion shop](models/Tonic.rbxmx) | 328 | 3504 | The moving knees sit below a level counter. Its surface stays at 2.93 studs beside a five-stud figure. This is a reach comparison with a block mannequin. |
| 10 | [Rime](blend/Rime.blend) | [Ice-armored rhino](models/Rime.rbxmx) | 269 | 2556 | The head turns 23°. The smallest separating gap between the head and the armor was 0.216 studs. The plates come off as one group. |
| 11 | [Tempest](blend/Tempest.blend) | [Storm hydra](models/Tempest.rbxmx) | 294 | 2952 | A raised center crown separates the outer heads. Yellow forked horns and lilac antlers keep the profiles distinct as the facial detail gets smaller. |
| 12 | [Caldera](blend/Caldera.blend) | [Volcano gorilla](models/Caldera.rbxmx) | 233 | 2332 | In the upright pose only the feet carry the weight. At the end, the two knuckle blocks meet the same ground plane as the feet. |
| 13 | [Atoll](blend/Atoll.blend) | [Village whale](models/Atoll.rbxmx) | 169 | 1828 | At 50 studs the flukes, fin and broad head survive the loss of window detail. The waterfall and mill are easier to pick out at 20. |
| 14 | [Halo](blend/Halo.blend) | [Eclipse fox](models/Halo.rbxmx) | 277 | 2716 | Count the gold tips from behind. In front, the burgundy fan leaves a gap around both pointed ears. |
| 15 | [Hatch](blend/Hatch.blend) | [Dragon egg](models/Hatch.rbxmx) | 298 | 2712 | Six lower panels form armor. Four upper panels fan into wings and two sweep back into a tail. Watch the loose plates at halfway. All 49 sampled opening frames cleared the dragon outside intended joints. |

## Verification

- **Blender 5.2.2** reopened all 15 files and checked 3,174 individual meshes, 31,712 triangles, UVs, material assignments, distinct poses and identical loop endpoints. Blender geometry QA found no errors in the final starting poses. Hidden opposing faces remain where closed blocks and wedges meet. Keeping each solid editable costs some extra triangles. The proof uses a separate orthographic camera and scales each subject to its tile.
- **Motion** checks sampled 193 poses each for the lid and hut. Hatch was checked on every integer frame from 1 through 49. Fixed armor attachments and intended overlaps in the telescoping torso were excluded. The upper panels deliberately separate during the transformation. These are sampled geometric checks, with no guarantee about arbitrary subframes.
- **Desktop Studio** checked 25 poses per model, scanned 17 poses per default Fit view and captured 45 distance shots plus 28 challenge images. On the scorpion and rhino, the reported values are conservative separating-axis gaps between oriented part boxes. The avatar beside Tonic is a five-stud scale mannequin. The reach check was visual. Physical interaction, mobile hardware and performance in a populated game were not tested.
- [Studio measurements](evidence.json) · [Joint and camera settings](catalog.json) · [Client test](StudioChecks.luau) · [Camera and poses](Viewer.client.luau)

## Rebuild in a separate working copy

The Python builders define the shapes and rig. [make.py](make.py) creates native Blender meshes, UVs, materials and keyframes, then reads the mesh dimensions and world transforms at frame 1. [assemble.py](assemble.py) maps these to Roblox Parts using the Workshop gallery writer and the lighting and stage from the earlier Facets place. The loader uses the authored joint parameters to reconstruct the motion. Hand edits in a saved Blender file stay local to that file. Running the builders again replaces generated output, so keep custom versions separately.

Run from this folder in a full checkout, with Blender 5.2 and Python 3 on the path. Intermediate transforms stay in the ignored `.build/` folder. The commands below use Blender and standard Python. For optional external checks only, `PRISM_QA_SCRIPTS` may point to a trusted installation of `qa_check.py` and `review_shots.py`. The latter is used only if you append `-- inspect` to the proof command.

```text
blender -b --factory-startup --python-exit-code 1 -P make.py
blender -b --factory-startup --python-exit-code 1 -P check_blends.py
blender -b --factory-startup --python-exit-code 1 -P check_lid.py
blender -b blend/Hatch.blend --python-exit-code 1 -P check_hatch.py -- --step 1
blender -b --factory-startup --python-exit-code 1 -P proof.py
python assemble.py
python verify.py
```

The final check compares the exported models to the place and validates the recorded screenshot set. For changed builds rerun [StudioChecks.luau](StudioChecks.luau) on the Play client, capture new images and refresh the results. Blender and Studio display colors and shadows differently.
