# Music and sound

61 songs and 272 sounds, all in `sound_data.sdat`. The [list](sound_list.md) shows their numbers and where they are played.

```
make sound                                  # write everything to extracted/sound/ (about 45 MB)
python3 tools/sound.py play 20              # render song 20 to build/sound/, with your edits
python3 tools/sound.py play se009           # the same for a sound
python3 tools/sound.py check                # read sound/ like the build does, and show how much memory each song needs
```

## Files
Each song and each sound has a folder, such as `music/20_bm200/` or `effects/106_se338/`. The first number is the one that
scripts use, the rest is the name the developers gave it.

| File | |
|---|---|
| `song.txt` | the notes and commands |
| `song.mid` | the same as MIDI |
| `bank.txt` | the instruments |
| `00.wav`, `01.wav`, ... | the recordings the instruments play |
| `info.txt` | volume, and whose instruments are used |

`make` applies the files in `sound/music/<folder>/` and `sound/effects/<folder>/`. Only edited files need to be there, and an
unedited copy changes nothing. `song.txt` and `song.mid` cannot be there together.

### song.txt
```
    tracks      0x0003          ; which of the 16 tracks are used, one bit each
    track       1, L0040        ; track 1 starts at label L0040; track 0 goes on here
    tempo       120
    program     5               ; an instrument of bank.txt
L0010:
    C4   100, 48                ; note, velocity 0 to 127, length
    rest        48              ; a note does not wait: the rest does
    jump        L0010
```
48 ticks are a quarter note. C4 is note 60. A `jump` back makes the song repeat, `end` ends a track, `call` and `return` play a part that is used
several times. A note of length 0 sounds until its recording ends.

Other commands: `pan` (64 is the middle), `volume`, `expression`, `main_volume`, `transpose`, `bend`, `bend_range`, `priority`, `tie`, `attack`,
`decay`, `sustain`, `release`, `slide`, `slide_from`, `slide_time`, `sweep`, `mod_depth`, `mod_speed`, `mod_type` (0 pitch, 1 volume, 2 pan),
`mod_range`, `mod_delay`, `repeat`, `repeat_end`, `note_wait`.

### song.mid
Channel n becomes track n. Type 0 and type 1 files work, with any number of ticks per quarter note.

| MIDI | Song |
|---|---|
| program change, tempo, notes, pitch bend and its range | the same |
| controllers 7, 10, 11, 1, 5, 65 | `volume`, `pan`, `expression`, `mod_depth`, `slide_time`, `slide` |
| markers `loopStart` and `loopEnd` | where the song repeats. Without them it ends |
| text such as `attack 120` | that command |
| everything else | left out, with a warning |

Programs are those of `bank.txt`, not General MIDI: program 0 is a piano only if the song's instrument 0 is one. Many songs have their drums in program 127.

### bank.txt
```
programs 128
0 wave     0  E3   127 127 127 126  64
2 square   3  C4   126 127 127 126  64
127 drums
    C3   wave     3  C3   124 127 105 110  64
1 split
    B3   wave     1  F3   127 127 127 126  64
    G9   wave     2  F4   127 127 127 126  64
```
The columns are: kind, number of the recording, the note at which the recording plays at its own speed, attack, decay, sustain, release, pan.
`square` plays a square wave (0 to 6, how wide the pulse is) and `noise` plays noise; the DS can play 6 square and 2 noise notes at once.
`drums` have one row per key, without gaps. `split` has up to 8 rows, each for the keys up to the one it names.

### Recordings
Uncompressed WAV with 8, 16 or 24 bits; stereo is mixed to mono. The build compresses new ones to 4 bits per sample (IMA ADPCM), or
to 16 bits if the original was stored that way. A loop in the file (`smpl`, "sustain loop" in many editors) is kept: what comes after it is
cut off, and its length is fitted to a multiple of 8 samples. A new recording gets the next free number.

### info.txt
`volume` from 0 to 127. `bank bm200` uses the instruments of that song instead of its own. A few songs and sounds share instruments; then `bank.txt` and the
recordings are in the folder that `info.txt` names, and the file there lists who else uses them.

## Limits
* **Songs:** the notes, instruments and all recordings of a song must fit in 163,840 bytes. The largest original needs about 151,600. The
  build stops if a song does not fit. One second of sound at 16,000 samples per second takes 8,000 bytes.
* **Sounds:** all loaded sounds share 458,752 bytes. The largest original has 64,644. A map loads the sounds it needs, so the build can only warn about a large one.
* **ROM:** when the archive grows, the build moves the small files behind it to the end. About 6 MB can be added before the ROM exceeds 64 MB.
* New songs can be added, see [adding_content](adding_content.md). The number of sounds is fixed.

## Where the game chooses
| | |
|---|---|
| Maps | the 7th number after `map` in `data/encounters.txt`; -1 is no music |
| Scripts | `music_play_41`, `battle_music_103`, `sound_play_43` (sound number + 10000 stops it), `sound_wait_44`. `make comments` writes the names behind them |
| Wild battles | one of 35, 36 and 37, table `0x02121F0C`; always 35 while flag 192 is set |
| Farm Islands | the BGM Board, table `0x02260B64` in overlay 0 |
| Menus and battles | numbers in the code, passed to `music_play` `0x0208BFE0` and `sound_effect_play` `0x0208C1D4` |

Names are lines in `symbols/sounds.txt`. They come from where the game plays something. After a change, run `make comments` and `make sound_list`.

## How good is `play`?
It follows the volumes, envelopes, slides and vibrato of the DS sound driver, but is not an exact copy: it does not drop notes when more
than 16 play at once, and its noise is random. An emulator with your ROM is the real test.

## In the code
* Tables `0x02121A60` (songs) and `0x02121ADC` (sounds) turn a number into an entry of the archive: song n is entry 272 + n, sound n is entry n.
* `sound_heaps_create` `0x0207AC64` makes the two memory areas; pointers `0x02183864` (music, 0x28000 bytes) and `0x02183860` (sounds, 0x70000 bytes,
  which also hold the index of the archive).
* 13 sounds are always loaded (table `0x02121A44`): 0 to 9, 27, 137 and 204. Others are marked with `sound_mark` `0x0208BE88`, loaded by
  `sound_load_marked` `0x0208BEB4` and freed by `sound_free_loaded` `0x0208BF10`. One state byte per sound is at `0x02231160`.
* At most 15 sounds play at once.
* The archive is a standard SDAT: 332 SSEQ (notes), 295 SBNK (instruments) and 331 SWAR (recordings) files, with names.
  `tools/sound.py` reads and rebuilds each of them byte for byte.

Boot-tested: songs changed through MIDI, a sound with a new recording, and an archive that has grown.
