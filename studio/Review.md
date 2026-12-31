# A Little Longer  /  Screening notes

**Contains the ending.** This is a focused ACR by the filmmaker. The review has no independent audience panel. The [director's sheet](plan.md) and the BeforeBlender lock in [Lattice](Record.json) precede photography.

## Reading the film

![Nine frames from the print, before fades](records/Story.png)

A gift can leave you wondering whether you are still needed. Honey is nearly used up. Reed has a whole candle's worth of time. I wanted the first act of kindness to look easy compared with the second. A tall wick has a very long way to bend to reach a small one.

The spent matches at the edge of the frame belong to an earlier part of the evening. The two characters have no hands. I let an eye travel before a body moves. On the way back I wanted one eye to open ahead of the other, as if it were checking whether coming back was safe.

The skeptical reading is that we watch a draft inconvenience two candles. The matchbox and the rain support that reading. The small failed catch and Reed's decision to lean back down carry most of the emotional weight. A viewer can miss the first spark, which lasts a quarter of a second. I kept that risk. The sustained catch has its own hold and sound.

## Does it read as clay?

![Detail photograph of the first transfer](records/Transfer.png)

This is a separate 1920 × 1080 photograph of frame 473 at 32 samples. Look just below the folded rim. A broad depression interrupts the small parallel ridges, then the ridges return on the next roll. The moulded shapes, pigment variation, irregular edge profiles and patches of roughness are all part of the scene. The grain is added later. The eyes are deliberately much glossier than the clay.

To test the competing explanation that grain alone is doing the work, I repeated the same frame with the thumb pressure removed. The test holds the camera, pose, sampling seed, pigment, broader surface variation, finish and grain fixed. There is a second control with the two warm lights at Honey's wick switched off. The bright flame geometry stays.

| Frame 155 | What to look for |
|---|---|
| [Release print before encoding](records/normal.png) | Warm forehead, shallow marks on the chin, cool edge on the far side |
| [Without the thumb bump](records/flat.png) | The chin loses the fine pressure pattern. The other clay texture remains |
| [Without Honey's lights](records/dark.png) | The eyes and brow lose their nearby source of warmth |

Across 66,990 face pixels, the mean red code value drops from 117.05 to 65.12 with those lights off. The distant window moves from 9.67 to 7.56. With just the thumb layer removed, 1,622 of 12,425 chin pixels change by more than six red levels. The 31,500-pixel window control stays identical. These [measurements](records/light.csv) use display codes from 0 to 255. They measure local contrast. The physical light output and the viewer’s impression of clay are separate questions.

An initial test asked only which of two candidate renders was closer to the encoded picture. It [accepted an unrelated shot](records/wrong-shot-before.csv). The revised test requires a close match in absolute terms too. It [rejects that shot](records/wrong-shot-after.log) and [rejects the flattened control](records/relief-control.log). See [relief.txt](src/relief.txt) for the exact patches and the squared errors of the (R + 2G + B) / 4 proxy.

## Performance and light

The window scene has 412 objects and 33 materials. Fourteen camera setups cover the performance. The fifteenth marker in the production stage is the handoff to the title. [Readback](records/stage.log) evaluates 1,368 frames in Blender. All 684 held pairs agree on the tracked values. The largest horizontal or vertical difference between the wick end and flame root is 0.005 scene units.

| Time | First frame | Check |
|---|---:|---|
| 19.250 s | 463 | Reed's wick is above Honey's, in the flame |
| 31.000 s | 745 | Honey loses both local lights |
| 46.500 s | 1,117 | Three exposures of false hope |
| 48.000 s | 1,153 | Both flames stay on |
| 57.000 s | 1,369 | The title begins in black |

The [pose log](records/poses.txt) has one frame number followed by nine integers per candle. They give flame scale, two light energies, two projected screen coordinates, two flame coordinates and two wick coordinates, scaled by 1,000. The [intent file](records/intent.txt) uses zero-based exposures. A separate Canary function specifies which lights should be active. I introduced seven faults in copies of the readback. The check rejected an extinguished second wick, a missed framing mark, a detached flame, a time slip, a missed transfer, an energy error and a light without a flame. These checks cover selected points and states. They cannot establish that every piece of the model is free of intersections.

The low angle and the tight insert let the outer flame run through the upper edge. I checked [105 consecutive poses](records/framing.csv) from frames 967 to 1,175. In 50, bright warm pixels reach the top row. The projected flame roots stay at least 17.1% of the corresponding picture dimension from the closest edge. When the wicks touch, the flames briefly read as one. The separation becomes clear as Reed lifts.

[Opening](records/Opening.png) · [The gift](records/Gift.png) · [Gust](records/Gust.png) · [Reed looks down](records/Look.png) · [The low angle](records/Bow.png) · [First attempt](records/First-attempt.png) · [Second attempt](records/Second-attempt.png) · [Afterward](records/Afterward.png) · [Pullback](records/Closing.png)

## The room as a soundtrack

At 27.531 seconds a short run of uneven knocks loosens the pane. The pressure builds ahead of the draft. Around the loss I take the room down until one drop can hold the scene at 34.320. The early attempt to relight makes a click. The sustained catch gets a short rush of air. A final pair of drops continues over the letters.

The [sound design](src/rain.txt) uses filtered air, short resonances, offset stereo events, early reflections and a soft limiter. All effects are synthesized. There is no voice or music. The near drops sound round and exaggerated, like water against a miniature pane. The [source meter](records/levels.txt) shows a peak of 21,585 out of 32,768 and one RMS value per second. In a first test a whole-track comparison let five missing seconds on the right pass. The release test checks each channel in tenths of a second too.

## Build and scope

A [clean build](records/clean.log) matched twelve baseline hashes. I also [rebuilt the stage](records/rehearsal.log) and [reopened the saved cut](records/packed.log). The packed PCM agreed sample for sample over the minute. The [Emperor receiver](records/profile.log) accepted 27 [code images](records/profiles/) and rejected a one-byte fragment. That checks the profile rules. It does not judge timing, acting or artistic quality.

I used Blender's Python scene interface, largely generated from Humboldt, and its bundled codecs. The shell launches programs, manages files and collects results. Cycles renders direct lighting with eight samples per film image. Soft secondary light is placed by hand. The dark areas retain some sampling noise under the added grain. This is a digital miniature with stepped poses. It does not simulate wax flowing or a physically shrinking candle. I tested the build inputs twice and made one full film render.

## The actual MP4

**Release disposition.** The picture, timing, sound and surface checks support release. I would keep the low light. The strongest visual evidence for the material is the way a highlight breaks up across a ridge under grazing light. In the wide shots at 960 × 540, the silhouette and the pressed edges do more of that work. The finest marks are easiest to see in close-up.

* [Clock](records/clock.log) and [transport](records/screen.log). The H.264 picture has 1,440 frames at 24 fps. The original AAC track made the muxer report [60.011 seconds](records/clock-before.log). Humboldt constrained the presentation to the picture length. A [byte comparison](records/duration-bytes.log) found three changed bytes, all in duration fields. The original media packets are intact. The movie and both track presentations now report 60,000 ms.
* [Audio](records/listen.log). Blender returned 2,880,512 stereo sample frames including the padded tail. I compared the first 2,880,000 to the stereo source. At four left-channel landmarks, searching ±2,304 samples gave zero offset. Across the full minute, squared error divided by source energy was about 0.32% left and 0.35% right. The mix survived the local dropout checks. I listened to the decoded minute in four-second sections.
* [Picture](records/picture.log). I sampled 10,800 RGB locations on each frame after decoding at 480 × 270, comparing against the corresponding two-by-two source averages. Over 1,368 frames outside the fades, the average absolute difference was approximately 2.99 levels. The largest frame mean was 3.70. The fades have separate black point and direction checks. [The table](records/decoded.csv) gives frame, mean absolute difference, decoded brightness and expected brightness. The last three columns use hundredths. The source column is before the fades.
* [Stepping](records/cadence.log). On all 661 interior pairs, the change at the preceding boundary exceeded the change within the pair. The test rejected a repeated frame across a boundary and a jump within a hold. This supplements the scene readback because the rain and the grain also move on twos.
* [Full-size relief](records/relief.csv). At frame 155 the decoded chin's mean squared error was 3.26 against the release and 9.42 against the flattened render. The brow gave 4.77 and 15.92. The window gave 3.05 for either candidate. Smaller is closer. This supports survival of the shading detail in this one shot.
* [Further challenges](records/adverse.log). The tests rejected a missing right channel for the first five seconds, a 1,000-sample delay, a repeated row number, a truncated table and a flash during the opening fade. I tightened the row reader after the first truncation test raised a generic bounds error. These are deliberate changes to copies of audio and inspection data.

The visual review used contact sheets at one-second intervals, additional samples around the gestures, full-size stills and the numerical checks above. I did not inspect every image by eye or conduct a continuous real-time viewing on a separate player.

[00–12](records/d0x.png) · [12–24](records/d1x.png) · [24–36](records/d2x.png) · [36–48](records/d3x.png) · [48–60](records/d4x.png) · [Release hashes](records/Release.sha256)

## Replay cost

Running the screening command alongside the original frames exposed a memory issue. The [first screening](records/first-screen.log) ended during the two-frame test. The checker had retained image buffers for the whole sequence. The version in this folder processes one pair with its preceding image in a short-lived function. Its Humboldt allocation limit is now 192 MiB. That limit applies to the cadence checker alone. The decoded frames still occupy about 747 MB of disk space.

The [complete replay](records/Screening.log) of the shortened command passed on the supplied movie. It gave the same cadence, sample offsets and relief measurements. The finished frame 155 matched the original print byte for byte. The film itself was unchanged during these checks.
