# Battle

The battle is overlay 2. All formulas on this page come from the code; damage, hit chance and critical hits were checked by running the
original functions with random values (1,500 to 3,000 cases each) and comparing. Friendship, aptitude, traits: [digimon_data](digimon_data.md).

## Formulas

### Damage (`battle_calc_damage`, `0x02251478`)

    attack  = (attack + equipment + traits + neighbours + 2 x power) x (2 + power / 16) x (1 + level / 180) / 4
              x (1 + (5 + aptitude / 3) / 90) x (0.95 to 1.04)  x 1.5 if the target is weak to the element
    defense = (defense + equipment + traits + neighbours) x (1 + level / 120)
              x (1 + (5 + aptitude / 2) / 65)  x 1.65 if the target resists the element
    damage  = (attack - defense) x stage factor + damage % of the equipment      (1 to 9999)

* `power` is `effect_a_value` of the skill. The attack uses the current stat, with "attack up" and "down"; the defense uses the stat without them.
* Stage factor of the attacker, from In-Training to the special forms: 0.9, 0.95, 1, 1.05, 1.1, 1.15 (floats at overlay 2 `0x0225F298`).
* If a neighbour gives a bonus, a fifth of the friendship is added to that stat as well.
* Aptitude is 0 for enemies.
* A critical hit doubles the damage. A guarded target takes half (`battle_action_hit`, `0x022587F4`).

### Hit chance (`battle_roll_hit`, `0x022510A8`)

    chance = (accuracy of the skill + accuracy of the unit, equipment and traits + (friendship / 10 - 3) x 2.2
              + level / 5 + (level - level of the target) / 4)
             x (1 - (evasion of the target, its equipment and traits + (its friendship / 10 - 3) x 1.4 + its level / 20) / 100)
             x (0.90 to 1.09)

It hits when the chance is above a random number from 0 to 99. A confused attacker always has 50%. Enemies have a friendship of 30.

### Other chances

| | |
|---|---|
| Critical hit | 1 + `critical_bonus` of the skill + unit + equipment + traits + level / 24 percent |
| Running away | 66 percent + equipment + traits |
| Counter | 50 percent for each hit while the stance lasts |
| Not obeying | below a friendship of 50: 70 - friendship percent |
| Attacks in a row | 1 to 4, from the difference in speed (`0x022518AC`) |

After a battle each partner gains 1 friendship (at most 100). One that fainted loses 4 and is left with 1 HP
(`battle_write_back`, `0x0225357C`).

## Units

Twelve units of 0x114 bytes start at `0x0225FB7C`: 0 to 5 are the player's, 6 to 11 the enemy's.

| Offset | |
|---|---|
| +0x08, +0x28 | enemy id, species |
| +0x20, +0x24 | EXP and Bits for the winner |
| +0x32 | friendship |
| +0x34, +0x38 | HP, highest HP (32 bits) |
| +0x3C, +0x3E | MP, highest MP |
| +0x40, +0x50 | four skills; their chances (enemies) |
| +0x62, +0x6A | four traits; the support trait, which works on the neighbours |
| +0x6C | aptitude |
| +0x6E, +0x6F | position (0 to 4 in front, 0x10 and up in reserve), size in places |
| +0x70, +0x71, +0x73 | level, family, stage |
| +0x74, +0x75 | status and its remaining turns: 1 poison, 2 confusion, 3 death, 4 paralysis, 5 sleep |
| +0x78, +0x79 | stunned, turns left of the counter stance |
| +0x84, +0x88, +0x8C | attack, defense, speed now (floats) |
| +0x90, +0x94, +0x98 | the same without "up" and "down" |
| +0x9C, +0xA0, +0xAA | evasion, accuracy (floats), critical chance |
| +0xAE, +0xB0 | two elements it is weak to, two it resists |
| +0xB4 to +0xF0 | bonuses from neighbours and traits |
| +0xF4 to +0x110 | bonuses from equipment |

## How a turn runs

`turn_order_build` sorts the units by speed. For each one, `unit_check_can_act` looks at stun, paralysis, sleep, confusion and friendship. The player's
menu or `ai_choose_action` picks a skill, then `battle_action_build` and `battle_action_effect` work out everything that will happen and store it as
a list of steps. The steps are then played one after the other from the table at `0x0225F5A4`:

| Step | | Step | |
|---|---|---|---|
| 00 | effect of the skill | 0E | a unit appears or is revived |
| 01, 02 | show the banner, wait for it | 0F | fade a unit |
| 06, 12 | damage and signs | 19 | knock back |
| 07, 13 | change MP | 1A, 1B | add HP, add MP without a number |
| 08, 14 | attack, defense, speed up or down | 1C | use up the item |
| 09, 15 | counter | 1D | draw the bars again |
| 0A, 16 | status | 1E | new turn order |
| 0B, 17 | cure | 1F | wait a number of frames |
| 0C, 18 | deaths | 25 | end |
| 0D | remove a unit | | |

Where two numbers are given they do the same for the two sides. The others (03 to 05, 10, 11, 20 to 24) are not worked out.
The timing of what you see is in [battle_animation](battle_animation.md).
