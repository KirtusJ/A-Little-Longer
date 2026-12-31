# A Little Longer · The HD edition

On a stormy windowsill, Honey has very little wax left. Reed has never been lit.

**One minute · 1920 × 1080 · 24 fps · stereo · no dialogue or music**

[Original edition and master restoration instructions](https://github.com/KirtusJ/A-Little-Longer/tree/9faa02698af209a8df8e9eb587a6f4c495df4618)

## The editable film

Open **A-Little-Longer-Remastered.blend** in Blender 4.3.2. The first scene opens on frame 1125. The window, lettering and scene-strip edit live in the same file. The stereo mix is packed. Use the camera and Cycles to judge the lighting. Solid mode shows the models and the changes of pose. The third scene is an editable workprint. Rendering it directly omits the final optical treatment and the post-production framing adjustments.

## What changed

The film retains the original cut points, its two-frame holds, the draft at 31 seconds, the second ignition at 48 seconds and the three-second title. The faint catch at 46.5 seconds lives for seven poses instead of three. The two flames lean apart. Reed pulls back before the little one dies. A short tick marks that loss. Small stretches on the wax runs accompany the bow. There is no fluid simulation.

The rain now strikes surfaces with different resonance, decay and noise. Its signature drops still fall into the quiet after the gust and over the title.

## How the picture was made

| Frames, starting at 1 | Source and treatment |
|---|---|
| 1–966 and 1177–1368 | The original master decoded in Blender. Canary gently filters low-contrast neighbours and reconstructs each axis with a four-tap kernel at quarter-pixel centres. |
| 967–1068 | The same reconstruction with extra camera coverage rendered in Cycles. A feathered overlap joins the original plate to the new upper rows before enlargement. |
| 1069–1176 | All 54 poses newly rendered at 1920 × 1080, five Cycles samples per pixel, with a revised camera, movement, wax and practical lighting. Additional camera coverage protects the flame tips during the bow and recoil. |
| 1369–1440 | A fresh 1920 × 1080 render of the sculpted title at 12 samples, with the original fade timing. |

The still of the reunion is a separate 20-sample photograph at frame 1199. It illustrates the editable miniature and is outside the movie sequence. The movie is a hybrid restoration. Enlarging the existing frames cannot recover all the surface detail that a full new render could capture.

## Tools and replay

The included Linux x86-64 Humboldt and Canary tools generate the stage, mix and finishing passes. Emperor EH02 checks cover generated code profiles. Shell scripts orchestrate these tools and Blender. Blender's Python API and its built-in H.264 and AAC support are required. Allow 12 GB of temporary space for a full reconstruction. Start from a new extraction with executable permissions preserved.

For a screening check of the distributed remaster, run the following from this directory.

```sh
./remaster screen /absolute/path/A-Little-Longer-Remastered.mp4
```

For a rebuild, start with the byte-exact original master from the link above. The compact screening file is not a reconstruction source. Use a separate extraction.

```sh
./remaster stage
./remaster recover /absolute/path/A-Little-Longer.mp4
./remaster expose
./remaster finish
./portrait
```

Read [the original plan](Original-Plan.md) and [the remaster review](Review.md). The original Lattice document is preserved as Record.json. Remaster.json continues it with separate records and locks. Lattice is optional for replay. The earlier production review and unused original tests remain in the original repository. The remaster launcher selects the applicable tests.

To repeat the matched comparison after a successful screening, run `./compare-cut /absolute/path/A-Little-Longer.mp4` with the original master. This rebuilds the proof from two decoded movies. Its four rows follow the two changes of framing, the weak flame and the next moment of darkness. Run from this directory so the evidence paths resolve.

The complete distributed release hashes refer to the production workspace. The Blender project is at the top level of this archive. The separate poster and movie are delivered alongside the archive. The original stereo WAV of this edition is packed into the Blender file and can be recreated with the stage command.
