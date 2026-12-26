# From an egg sketch to a custom pet mesh

**Optional artist workflow.** This is a research checklist for a future Blender asset. The Blender export, mesh import and performance comparisons below have not been run. The Studio examples work independently of this workflow.

## Design the reveal first

Sketch the closed egg, the first unobstructed pose and the pet viewed from behind its owner. Carry one motif across all three. For example, a pair of mint chevrons on the shell could become the tips of a rabbit’s bent ears and a chevron on its tail. Give the animal a different outline from the egg so the hatch reads even with the effects turned off.

Block out the torso, head and one recognizable feature. Pose the rough model for the reveal before polishing details. This follows [Blender Studio’s advice on presenting expressive sculpts](https://studio.blender.org/blog/sprite-fright-sculpting-advice-for-production/). Try the silhouette in solid black at a proposed 64-pixel inventory size. If two pets look alike, change the ears, posture or tail before adding colors or rarity badges.

For an animal-specific walkthrough, Zha Art’s published YouTube chapters cover [modeling at 0:40](https://www.youtube.com/watch?v=NcDIAaKUEyM&t=40s), [unwrapping at 38:24](https://www.youtube.com/watch?v=NcDIAaKUEyM&t=2304s), [texturing at 56:41](https://www.youtube.com/watch?v=NcDIAaKUEyM&t=3401s) and [a simple rig at 1:40:22](https://www.youtube.com/watch?v=NcDIAaKUEyM&t=6022s). These are chapter references from the description. The artist’s shader setup would need separate testing in Roblox.

## Build a rigid companion in Blender

1. **Choose a size and origin.** Measure the Studio blockout in studs. Record height including ears, width including wings and the distance from the pivot to the soles. For a new grounded model, center the feet around the scene origin on the floor. For a replacement, match the original pivot and forward direction so the reveal stays framed.
2. **Spend geometry on the outline.** Use closed volumes, outward normals and mostly quads. Give ears and both halves of the egg real thickness, including the broken rim. Inspect the open shell from above. Keep the halves separate if they move independently. Roblox caps each general mesh at 20,000 triangles. Aim well below that ceiling, especially for pets seen in crowds. [Roblox geometry requirements](https://create.roblox.com/docs/art/modeling/specifications)
3. **Map the face deliberately.** Place UV seams behind the head or under the belly. Check a grid for stretched pupils, leave padding between islands and paint beyond their edges to reduce color bleed. Start with one color atlas and one material per mesh. Compare a 256 × 256 atlas with a 512 × 512 version at hatch distance, keeping the smaller one if the eyes still read. [Blender UV packing](https://docs.blender.org/manual/en/latest/modeling/meshes/uv/editing.html) · [Roblox texture guidance](https://create.roblox.com/docs/art/modeling/texture-specifications)
4. **Export a clean copy.** Select only the intended meshes. For textured FBX, select Copy under Path Mode, embed the textures and use FBX Unit Scale under Apply Scalings. Disable Bake Animation for this static export. Keep the editable source. [Roblox FBX settings](https://create.roblox.com/docs/art/modeling/export-requirements)

## Compare in a fresh Studio place

In the [3D Importer](https://create.roblox.com/docs/studio/importer), turn off **Upload to Roblox** for iteration. Check **Scale Unit**, **World Forward** and **World Up** against the blockout. Use **Set Pivot to Scene Origin** when the scene origin is the intended model pivot. Preserve separate animated pieces by leaving **Merge Meshes** off. Check each hinge with **Use Imported Pivot**.

| Test | Pass condition | First fix if it fails |
| --- | --- | --- |
| Rotate one full turn on the hatch pedestal | Feet stay centered and the pet faces the camera at rest | Correct the origin or forward axis |
| Inspect shell separation and first clear pose | No missing interiors, floating eyes or shell through the face | Repair normals and rim thickness, then adjust the opening arc |
| Compare inventory, hatch and follower views | Eyes stay legible up close and the outline stays distinct at play distance | Simplify markings, widen gaps or enlarge the key feature |
| Test one pet, then a crowd with identical camera and lighting | Record frame time and draw calls for the blockout and mesh on the same device | Reuse mesh and texture assets, simplify small details, then measure again |

Start with automatic render fidelity for distance-based detail. A crowd near the camera still needs a low-cost base mesh. For a purely decorative pet, disable collision and use simple box collision geometry. Record the device, graphics setting, visible count, mesh triangles, texture size and screenshots with each comparison. [Mesh rendering and collisions](https://create.roblox.com/docs/parts/meshes) · [Measuring draw calls and reusing assets](https://create.roblox.com/docs/performance-optimization/improve)
