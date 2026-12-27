# Sketchbook · Three more hatches

These three sketches became Pip, Miso and Tack in [Bloom Bay](../bloom-bay/README.md). The original briefs below show where the design started. The first collection, Tidepool, contains Briar, Sorbet, Cinder and Vesper.

## Pick the outline first

| Study | Shape to recognize at a glance | Body / trim / mark | Egg hint | Follower idea |
| --- | --- | --- | --- | --- |
| **Pip · elephant** | Two broad ear discs, with a short trunk curving sideways between the paws | `81A9E1` / `384E91` / `FFB080` | Two peach half-moons flanking a short curved stripe | Two measured steps, then a trunk lift as Pip catches up. Set the foot down before the trunk settles. |
| **Miso · snail** | A low foot, one high shell dome and two slim feelers reaching above the face | `B5DE72` / `305C4A` / `FF9A54` | One off-center orange coil that crosses the shell seam | Glide at an even height. The feelers lean back on acceleration and spring forward at rest. |
| **Tack · crab** | A wide flat body with two pincers held above the eyes at different heights | `FF6850` / `8B3047` / `FFE48B` | A pair of open yellow crescents with their tips pointing inward | Scuttle sideways in short bursts. Let the higher claw close once at the stop. |

## Block out each study

Start with the `oval` helper in `src/Critters.luau`. The forward axis is +Z. Keep the lowest contact at Y = 0 and center the pivot between the ground contacts. Preserve the dark `Eye` and white `Catchlight` pairing. The names below refer to existing shapes to adapt. Give the new anatomy its own names.

### Pip

Flatten Briar’s `Ear` and `Velvet` into wide discs behind the head. Use Cinder’s `Ring` sequence as a construction pattern for a tapered trunk, with the bend below the pupils. Keep the bases of both `Paw` shapes visible.

**Watch for a mouse silhouette.** If the ears alone dominate, move them lower and swing the trunk tip beyond one cheek. Test the outline again with the pink centers hidden.

### Miso

Stretch `Coat` toward the rear along Z to form the foot. Set a single, deep oval behind the head for the shell and offset it sideways so the dome peeks out from the front. Borrow the structure of Sorbet’s `Gill` and `Gill spot` for two narrow upright feelers with rounded tips. Keep the eyes on the face.

**Watch for a second rabbit.** If the feelers read as solid ears, thin their stems, widen their separation and expose more shell above the head. Check the frontal view before adding any spiral detail.

### Tack

Flatten Sorbet’s `Head` and compress the `Bib`. Rotate two of Vesper’s `Wing` ovals per side into open pincers. Give each inner tip a yellow marking. Repeat the small `Paw` form along each side to suggest legs.

**Watch for another axolotl.** A solid fan at eye level suggests gills. Lift the claws, leave a clear notch in each one and lower the legs. If the openings disappear at inventory scale, widen the gaps before adding outlines.

## Review card

1. At 64 × 64 pixels, compare a solid silhouette against its closest neighbor in the collection. Ask someone to name the animal without seeing its name or egg.
2. Show the full-color pet front-on, then turn it 35° each way. Check both eyes, the signature outline and the contact point. Look for parts floating away from the body.
3. Play the hatch beside two other pets. Confirm that the shell clears the signature feature and that the face is still visible when the burst fades.
4. Record the first wrong guess, the single change made and the result of repeating the test. A new hue alone cannot resolve a silhouette collision.

When implementing, give the new species its own head height, proportions, appendages and face logic. Update the collection layout and test each selection. A catalog entry only supplies a name, species and colors.
