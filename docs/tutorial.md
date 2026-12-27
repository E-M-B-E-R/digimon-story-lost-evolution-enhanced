# Tutorial: your first hack

One build and six small edits, each in a different kind of file. All of them show up in the first minutes of a new game, up to the end of the
first battle. Do step 1 first; the others can be done in any order.

You need `git`, `make` and Python 3 (on Windows, inside WSL; see "What you need" in the README), a text editor, your own copy of the English-patched ROM, and a DS
emulator such as melonDS. You do not need to know how to program for steps 1 to 5.

## 1. Build the game

In the folder of your fork:

    cp /path/to/your.rom "Digimon Story - Lost Evolution Patched.nds"
    make setup
    make init
    make

`make setup` and `make init` are needed only once. `make init` checks that you have the right ROM and tells you if not.

`make` writes `build/asm_rom.nds`. Open that file in the emulator. Without edits it is the enhanced game described in the [README](../README.md).

From here on, every step is the same: edit a file, run `make`, open `build/asm_rom.nds` and start a **new game**. A save file keeps
your Digimon, items and the characters of the place you saved in, so an old save may not show an edit.

* `git diff` shows what you have changed.
* `git checkout -- data/gifts.txt` puts one file back. It throws your changes to that file away.
* If something is wrong, `make` stops and names the file and usually the line.

## 2. Change what someone says

Open `text/MESPAK03.tsv` and find the line that starts with `0`:

    0	Oh, ^P! \nPerfect timing!\nDid you see that? ...

`0` is the number of the message. After it comes a tab, then the text. `\n` starts a new line and `^P` is the player's name.
Change the beginning, and keep the number and the tab:

    0	Hello, ^P! \nWelcome to my first hack!\nDid you see that? ...

**In the game:** Hiroyuki says it on the second map, as the first line of the story.

More: `docs/text_system.md`

## 3. Change a gift and an enemy

The first Digimon you receive is in `data/gifts.txt`. Find these two lines:

    19 0x2958 scan_rate_set 77 100  # Agumon
    19 0x2964 give_digimon 77 1  # Agumon

77 is Agumon's species number and 1 is the level. `data/species.txt` lists the numbers. 82 is Gabumon:

    19 0x2958 scan_rate_set 82 100  # Agumon
    19 0x2964 give_digimon 82 5  # Agumon

The text after `#` is only a comment. `make comments` updates the ones in `data/scripts/`.

The first enemy is at the top of `data/enemies.txt`. Change two of its values:

    enemy 0  # Numemon
        hp                 40
        bits               250

**In the game:** answer "Of course!" when you are asked to become Agumon's Tamer. You fight with a Gabumon at level 5. The story still
shows and names Agumon, because that is a different part of the script. Numemon has less HP and leaves 250 Bits.

More: `docs/digimon_data.md`, `docs/enemies.md`, `docs/data_tables.md`

## 4. Recolour a Digimon

    make graphics
    mkdir -p graphics/sprites
    cp extracted/graphics/sprites/1106_numemon_battle.pal graphics/sprites/

`make graphics` writes every picture as a PNG with a `.pal` file, its list of colours. Only files you put in `graphics/` are used.

Open `graphics/sprites/1106_numemon_battle.pal`. Each line is one colour: red, green, blue, from 0 to 255. These four near the top are
Numemon's greens:

    49 115 33
    82 173 33
    165 231 33
    231 255 90

Swap red and green in each of them:

    115 49 33
    173 82 33
    231 165 33
    255 231 90

**In the game:** the Numemon in the first battle is orange. Its portrait and the small one on the top screen stay green, because
they are other pictures (`2082_numemon_face`, `1429_numemon_small`).

To draw instead, copy the `.png` and edit it in a program that does not blur edges. Keep its size and use only its own
colours. The build tells you when a pixel or a colour does not fit.

More: `docs/graphics.md`

## 5. Put something on a map

Draw the first map of the game:

    make maps SCRIPT=14

Open `build/maps/0014_map1040.png`. Red is where nobody can walk and yellow crosses are positions the script uses. The picture is
twice the size of the map, so the spot 300,244 in it is 150,122 in the files.

In `data/maps.txt`, find `objects 18  # map 18` and add the `object` line:

    objects 18  # map 18
        characters  under
        object      847  150 122  0  normal map

847 is the number of a picture in `extracted/graphics/sprites/` (a cluster of crystals), then come x and y. Run `make maps SCRIPT=14`
again to see it without playing.

**In the game:** the crystals stand on the path in the first scene, next to the player.

More: `docs/maps.md`

## 6. Add a line to a scene

This one adds something new instead of changing a value. First add a message at the very end of `text/MESPAK03.tsv`, with a tab after
the number:

    0x12D1	This line is new.\nI was not in the original game!

Then open `data/scripts/0015.s`, the script of the second map, and find this line:

        say_93                 9, 0x181, 1    ;= "See, I told you I wasn't lying, Takuto!"

A script is a list of commands. This one makes character 9 say message 1, with portrait 0x181. You cannot simply put a line
below it: the game finds some parts of a script by their position, so the original commands have to stay where they are.
Replace it with a call to a new part, and two commands that do nothing to fill the space:

        call_6                 NewLines
        nop_30
        nop_30

A command takes 4 bytes, plus 4 for each value behind it. `say_93` with three values took 16. `call_6` takes 8 and each `nop_30` 4,
which makes 16 again.

Now add the new part just above the line `.data` near the end of the file. It can hold as many commands as you need (a script may
grow to 64,116 bytes):

    NewLines:
        say_93                 9, 0x181, 1
        say_93                 9, 0x181, 0x12D1
        ret_7

`ret_7` goes back to where the call was.

**In the game:** Hiroyuki says the new line right after "See, I told you I wasn't lying, Takuto!".

More: `docs/script_vm.md`

## 7. Change the code

`src/funcs/` holds functions of the game that are ready to edit. `BattleCalcReward.s` adds up what a battle gives. It
runs once for EXP and once for Bits, and keeps the sum in `r4`. The part for Bits ends just above the label `.loc_022402F0:`. Add one
instruction there:

        addne r4, r4, r2, lsr #5
        add r4, r4, #500
    .loc_022402F0:
        mov r0, r4
        pop {r4, pc}

The function is now longer than the original. The build finds a place for it and leads the game there.

**In the game:** the result screen of the first battle shows 500 Bits more: 750 with the enemy from step 3, 600 without.

More: `docs/hooks.md`

## Share your hack

    make patch NAME=my-first-hack

This writes `build/my-first-hack.bps`, a file with only the differences. Share that file, never the ROM. Players apply it to their
own copy of the English-patched ROM with a program for BPS patches, such as Flips.

More: `docs/patching.md`

## When something goes wrong

* **The build stops:** read the last line it prints. It names the file and what does not fit.
* **The edit does not show:** check that `make` lists your file under "modules changed", that the emulator opened
  `build/asm_rom.nds`, and that you started a new game.
* **The game freezes:** go back to the last version that worked (`git stash` puts all your changes aside, `git stash pop` brings them
  back) and add your edits again one at a time.
* **Save your work often:** `git add -A` and `git commit -m "what I changed"` keep a version you can return to. ROMs are never
  included.
