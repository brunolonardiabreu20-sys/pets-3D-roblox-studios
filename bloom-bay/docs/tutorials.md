# Five Blender motion studies for egg-hatched pets

These notes use selected caption passages and creator chapter lists from five YouTube tutorials. Four caption tracks were automatic. The pet exercises below are adaptations to try in Studio. The example frame counts in the tutorial notes belong to the creators. The [Studio code](../src/BloomPets.luau) uses four-second loops. You can [edit their poses in Blender](blender.md).

## Pip · give the elephant weight

In [Pierrick Picaut’s overlap exercise at 3:36](https://www.youtube.com/watch?v=T5R4GT-cuz4&t=216s), the tail bends back as the body crosses its fastest point. He [matches the loop ends at 4:15](https://www.youtube.com/watch?v=T5R4GT-cuz4&t=255s) and [delays each successive joint at 5:13](https://www.youtube.com/watch?v=T5R4GT-cuz4&t=313s) by another frame or two.

**Try in Studio.** Plant a front foot, transfer weight over it and let the ear swing past the cheek as the head slows. For a segmented trunk, use the same bend on successive joints with a small growing delay. Keep the base fixed to the face. Watch from the side as the step ends. The trunk tip should finish last, without passing through a foot or snapping at the loop seam.

**In this build** the lift pulse reaches each successive `Curl` link 0.036 s later. The delay from the first link to the tip is 0.324 s. The head begins to settle while the tip is still moving. Scrub near 2.43 s. [See Pip](../media/pip.jpg).

## Miso · let the snail glide to a stop

Into Animation [spots a second shuffle at 17:06](https://www.youtube.com/watch?v=BIzmYLXoTHA&t=1026s). In the [diagonal slide at 17:32](https://www.youtube.com/watch?v=BIzmYLXoTHA&t=1052s), the two horizontal position curves speed up again just before the stop. The creator [edits two controls together at 18:13](https://www.youtube.com/watch?v=BIzmYLXoTHA&t=1093s) and [checks the other axis at 19:23](https://www.youtube.com/watch?v=BIzmYLXoTHA&t=1163s). This lesson uses a different character. The relevant idea is the spacing of the slide.

**Try in Studio.** Track a point at the shell base across equal time intervals. During the final slowdown, the distances should shrink smoothly. If the shell lurches, inspect both horizontal axes. Keep the underside on the ground and let the feelers finish their sway after the body stops, using [Picaut’s follow-through at 1:49](https://www.youtube.com/watch?v=T5R4GT-cuz4&t=109s).

**In this build** one sinusoid drives the base only along Z, over 0.47 stud from end to end. Motion slows at each turn. The shell rocks on top and the two `Stem` controls carry the feelers. The side angle on the card makes the spiral visible. [See Miso](../media/miso.jpg).

## Tack · separate the crab’s scuttle from its snap

Polyfjord [flattens a circular foot path at 5:18](https://www.youtube.com/watch?v=imbIsNAvUpM&t=318s) to give the foot time on the ground. At [7:06](https://www.youtube.com/watch?v=imbIsNAvUpM&t=426s) he shifts a pair of legs by 10 frames in a 20-frame cycle. [Separate direction controls at 13:03](https://www.youtube.com/watch?v=imbIsNAvUpM&t=783s) let his four-legged character travel sideways. Picaut’s [crab example at 1:09](https://www.youtube.com/watch?v=T5R4GT-cuz4&t=69s) adds a slight delay to the eyes and claws.

**Try in Studio.** Keep the face aimed at the viewer while the feet work sideways. Stagger neighboring legs so one group is supporting the shell as another lifts. Give the claws a little lag during the scuttle. For the snap, open deliberately, close quickly and hold the closed shape briefly. Pause at contact and check the gap between the two tips.

**In this build** alternating feet are half a cycle apart. Each foot spends 46% of a step moving between anchors, then holds until the next step. `NipL` and `NipR` hinge around the claws at 1.12 s and 2.88 s. Compare the [open pose](../media/tack.jpg) with the snap.

## Luma · keep the dragon’s face visible in flight

Jimmy Mole Digital’s stylized flying pet [rises as the wings push down at 2:07:23](https://www.youtube.com/watch?v=S2zUcWApoWY&t=7643s). At [2:11:09](https://www.youtube.com/watch?v=S2zUcWApoWY&t=7869s) he reverses the pose halfway through the cycle. He [offsets the tail at 2:17:12](https://www.youtube.com/watch?v=S2zUcWApoWY&t=8232s), [flags excessive swing at 2:18:18](https://www.youtube.com/watch?v=S2zUcWApoWY&t=8298s) and builds a [small idle flap at 2:24:09](https://www.youtube.com/watch?v=S2zUcWApoWY&t=8649s).

**Try in Studio.** Check the high and low wing poses from the front before tuning speed. Then add a tucked return pose so a tip takes a different route on the way up. If a wing hides an eye or horn at follower size, shift its shoulder pivot. Reduce tail swing until the face is the first thing you see.

**In this build** the six wingbeats in four seconds share a phase with the body's small upward pulse. The `Fan` controls lag the wings. Each of the eight tail segments falls farther behind. The slower body sway keeps the flap from feeling mechanical. [See Luma](../media/luma.jpg).

## Biscuit · fix paw drift before adding a pounce

Ovi Gomy [checks leg reach at 1:44](https://www.youtube.com/watch?v=CNd7nqUgnj0&t=104s) and [spots a triangular paw path at 3:17](https://www.youtube.com/watch?v=CNd7nqUgnj0&t=197s). Smoothing the apex introduces a new problem. At [4:15](https://www.youtube.com/watch?v=CNd7nqUgnj0&t=255s) he shortens the handles near ground contact to reduce apparent sliding. He [shifts the rear legs 15 frames at 6:35](https://www.youtube.com/watch?v=CNd7nqUgnj0&t=395s) in a 100-frame cycle. The later [path test at 9:13](https://www.youtube.com/watch?v=CNd7nqUgnj0&t=553s) still shows forward slip when travel and stride speeds disagree.

**Try in Studio.** Mark one planted paw against a floor seam. If it stays flat but moves across the seam, match stride length and cadence to travel speed. For the pounce, compress before lift-off, rise quickly, slow around the peak and accelerate toward touchdown. See [Into Animation’s jump curve at 8:53](https://www.youtube.com/watch?v=BIzmYLXoTHA&t=533s) and the [one-frame retiming experiment at 16:37](https://www.youtube.com/watch?v=BIzmYLXoTHA&t=997s). Check that the paws land before the chest finishes compressing.

**In this build** rear paws trail the matching front paws by 15% of a stride. The crouch peaks at 1.827 s, the parabolic hop runs from 1.94 s to 2.66 s and the landing compression peaks at 2.76 s. The puppy trots in place. A walking follower still needs travel-speed matching. [See Biscuit](../media/biscuit.jpg).

[Review the actual measurements](verification.md) · [Back to Bloom Bay](../README.md)
