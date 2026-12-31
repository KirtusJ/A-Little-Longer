# A Little Longer

Two candles, one saucer and a loose window on a rainy night.

[![Honey and Reed on the windowsill](film/A-Little-Longer-Poster.png)](film/Screening.mp4)

**[Watch the original cut · compact screening copy](https://github.com/KirtusJ/A-Little-Longer/raw/refs/heads/main/film/Screening.mp4)**

One minute · 960 × 540 · 24 fps · stereo · no dialogue or score

## Original edition

- [Editable Blender project](film/A-Little-Longer.blend) with the window, the clay lettering and the assembled cut
- [Studio kit](film/A-Little-Longer-Studio.zip) with the source, tools and review records
- [Full-size poster](film/A-Little-Longer-Poster.png) and [file fingerprints](film/SHA256SUMS)

## Inside the studio

Read the [director’s sheet](studio/plan.md), [production guide](studio/README.md) and [adversarial review](studio/Review.md). The [source](studio/src) and [Lattice record](studio/Record.json) preserve the staging and its decisions.

Humboldt directs the miniature, Canary handles native processing and timing checks, and Emperor supplies the checked code profile. Blender 4.3.2 renders the stepped poses in Cycles. The sound was synthesized for this film.

### Restore the original master

The master is preserved byte for byte in [part 00](film/A-Little-Longer.mp4.part00) and [part 01](film/A-Little-Longer.mp4.part01) to meet the upload limit. The smaller screening copy uses a separate encode. After cloning, run these commands from the project root.

```sh
cd film
cat A-Little-Longer.mp4.part00 A-Little-Longer.mp4.part01 > A-Little-Longer.mp4
sha256sum -c SHA256SUMS
```

On Windows, open Command Prompt in the film folder and run `copy /b A-Little-Longer.mp4.part00+A-Little-Longer.mp4.part01 A-Little-Longer.mp4`.
