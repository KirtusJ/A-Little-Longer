# Full-quality masters

[Return to the screening room](README.md)

The complete MP4s are stored in numbered parts to fit the upload limit. Joining the parts reproduces the exact release bytes without transcoding. The standalone [original](film/Screening.mp4) and [HD](remaster/Screening-HD.mp4) screening copies use more compression.

| Edition | File size in bytes | Parts, in order | Verification |
|---|---:|---|---|
| Original | 69,553,603 | [00](film/A-Little-Longer.mp4.part00) · [01](film/A-Little-Longer.mp4.part01) | [SHA-256](film/SHA256SUMS) |
| HD remaster | 98,426,495 | [00](remaster/A-Little-Longer-Remastered.mp4.part00) · [01](remaster/A-Little-Longer-Remastered.mp4.part01) · [02](remaster/A-Little-Longer-Remastered.mp4.part02) | [SHA-256](remaster/SHA256SUMS) |

Clone the repository or extract its ZIP, then run the commands from the project root. Both masters will appear beside their parts.

### Linux and macOS

```sh
cat film/A-Little-Longer.mp4.part0[01] > film/A-Little-Longer.mp4
cat remaster/A-Little-Longer-Remastered.mp4.part0[012] > remaster/A-Little-Longer-Remastered.mp4
(cd film && shasum -a 256 -c SHA256SUMS)
(cd remaster && shasum -a 256 -c SHA256SUMS)
```

On Linux, `sha256sum -c SHA256SUMS` also works inside each directory.

### Windows Command Prompt

```bat
cd film
copy /b A-Little-Longer.mp4.part00+A-Little-Longer.mp4.part01 A-Little-Longer.mp4
certutil -hashfile A-Little-Longer.mp4 SHA256
cd ..\remaster
copy /b A-Little-Longer-Remastered.mp4.part00+A-Little-Longer-Remastered.mp4.part01+A-Little-Longer-Remastered.mp4.part02 A-Little-Longer-Remastered.mp4
certutil -hashfile A-Little-Longer-Remastered.mp4 SHA256
cd ..
```

Compare each printed hash with the corresponding master entry in the table’s checksum file.

## Reproduction notes

For a new HD build, feed the restored original master to the [HD studio launcher](remaster/studio/README.md). For screening QA, supply the restored master of the edition under test. Each kit has its own source and instructions.

The HD screening copy was made from the same finished plates and mix as the HD master. The [Humboldt screening script](remaster/screening.txt) selects the lighter encode. The original and HD masters remain the reference for the published ACR measurements.
