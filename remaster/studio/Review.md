# A Little Longer · Remaster review

A focused self-review using Kirtus Justus’s Adversarial Claim Review. The original master and the new edit are separate editions. This assessment has no independent viewer panel.

## Did the story survive?

The moment to protect was Honey opening one eye while Reed waited. The strongest objection to changing anything was that a longer false start could turn the scene into a demonstration of candle mechanics. The duration of the second bow therefore stayed fixed. The fragile ignition begins on the same pose but persists four poses further into the recoil, with different leans on the two flames. Honey still wakes at the same point.

[Four matched pairs](evidence/Comparison.png) show the original on the left and the new print on the right at frames 967, 1069, 1127 and 1131. Read the last two rows together. At the scale of the small proof the second wick should go from a visible little flame to an unlit tip. The contact itself can still look like a single flame. That overlap belongs to the instant when both wicks touch.

## What the checks cover

- [Scene readback](evidence/poses.log) covers 1,368 acting frames and 684 holds. Deliberately damaged records for time, camera, contact, attachment, flame state, energy and phantom light were rejected. This tests the scene data. The movie needs its own checks.
- [Packed edit](evidence/replay.log) shows a 1,368-frame scene strip, 72-frame title and 1,440-frame stereo strip. Both channels matched the source over the programme. Blender returned 512 extra stereo sample frames beyond the minute. The duration checks use presentation time.
- [Filter and code checks](evidence/controls.log) include row boundaries, constant fields and channel isolation. A wrong-sized plate, a wrong overscan strip and an incomplete code image were rejected. The Emperor receiver accepted 37 EH02 images. Acceptance concerns profile structure, not what an image looks like.
- [Framing](evidence/framing.csv) counts bright pixels on the top row of 105 finished poses. The margin column describes the projected wick in the scene before the final lift. The [original measurements](evidence/Original-framing.csv) use a smaller image size, so the meaningful comparison is how many poses touch the edge. The threshold is red above 239 and green above 168. It can miss dim flame edges and diffuse glow.
- [Edit comparison](evidence/comparison.csv) samples 5,400 positions on the first frame of each hold at a common 480 × 270. Its proxy is (R + 2G + B) / 4. Section 0 contains the retained camera views, 1 the low bow, 2 the new close-up and 3 the lettering. The last two columns compare each retained view with the same original pose and the preceding one. This is a timing check, not a perceptual quality score. The [identical-input control](evidence/zero-control.csv) gave zero difference throughout.
- [Lattice](Remaster.json) continues the original Release lock. HDStage captures the three draft records. The first linking attempt found the native graph runtime missing. I built and checked the shipped backend, reopened the document, pinned the records to the original proof and saved HDInputs. The original document remains available separately. The CLI revision was 712071097c1ab8155fb35a4e12cdd62ff571bb07.

## Boundaries

Only the return insert and the title are completely new native HD images. There is still fine noise in the amber light and the reconstructed shots have less detail than a full re-render. The wax moves locally rather than flowing continuously. Blender’s bundled Python API and codecs remain part of production. Separate media utilities were used for inspection and measurements. No new voice, score or library sound was added.

## Findings on the assembled plates

The original top edge crossed the bright part of a flame in 50 of 105 exposures. The revised photographic plates measured zero of 105. An intermediate correction still had three contacts in the low-angle setup. A second lift over the recoil removed those last contacts. No crop test promises complete visibility of low-intensity glow.

The new view reads best when Reed withdraws. A small flame remains on Honey, shrinks and disappears independently. This gives the pause before the last try a more specific cause. The bend is less claustrophobic. Its cost is less room for the lower edge of Reed’s face during the early part of the close-up.

The [plate manifest](evidence/negative.sha256) identifies all 684 acting exposures and the separate title image. The archive includes the programs to reconstruct them. Uncompressed intermediates are omitted. Obtain the source master separately from the original repository.

## Final disposition

**Accept as a hybrid 1080p remaster. Preserve both editions.**

Blender reopened 1,440 frames at 24 fps. Both tracks have 60.000-second presentation durations. All 661 measured interior pairs changed less within the hold than at the preceding boundary. At each of the 578 retained poses with a preceding pose available, the remastered frame was closer to its matching original than to the previous pose. Average sampled absolute difference in that group was 2.443 levels. This agrees with the locked edit.

The H.264 print retains the independent spark at frame 1127. By frame 1131 it has vanished. The final catch is still deliberately shared at contact, and the next wide shot resolves the separate flames. I reviewed stills across the full minute, a denser sequence around the catch and the soundtrack in consecutive excerpts. I did not inspect every pixel or perform an audience test.

The AAC print measured −24.2 LUFS integrated and −3.6 dB true peak. Four reference windows showed zero lag. The channel checks rejected a simulated five-second dropout and a shifted soundtrack. The two error messages at the end of the [screening log](evidence/watch.log) are these expected negative controls. The rain has more variation, though several large drops still have a rounded synthetic ring.

[Stream metadata](evidence/streams.json) · [Clock](evidence/durations.log) · [Loudness](evidence/loudness.log) · [Release fingerprints](evidence/release.sha256) · [Lattice verification](evidence/lattice-print.log)
