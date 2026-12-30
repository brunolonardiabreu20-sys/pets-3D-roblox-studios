# Roblox pet lab

## Starting a new game or pet

Read [the modeling guide](docs/modeling.md) and pick a reference for the intended camera and action. [Prism](Prism/README.md) contains 15 Blender and Studio studies. [Facets](Facets/README.md) and [Wildcards](Wildcards/README.md) compare five characters in angular and rounded styles. For this series, start with blocks and wedges, including the small details. For eggs, look at [Bloom Bay](bloom-bay/README.md) and the [Tidepool hatch code](src/Hatch.luau).

## Preserve the examples

- Make adaptations in a separate working copy. Keep hand-edited blends and Studio scenes safe when regenerating files.
- Keep shared helpers in `tools/`. Tidepool’s `build.ps1` packages every Luau file directly in `src/`. Prism depends on the lighting and stage in `Facets/Facets.rbxlx`.
- Honor the existing pivots and group names. Place art in the game separately from gallery cameras, character-spawn settings and comparison controls. Standalone models have collision disabled.
- When editing geometry, inspect the result in motion and at gameplay distance. Capture 5, 20 and 50 stud shots for comparisons. Include known problems and any device or physics tests that were skipped.
- From the repository root, run `python Prism/verify.py`, `python Facets/verify.py` and `python Wildcards/verify.py`. See [the Blender commands](Prism/README.md#rebuild-in-a-separate-working-copy) for saved-file checks, lid travel and egg panel clearance. Verification of stored files is separate from a new Studio playtest.
