# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| BASIC program | 48 lines, 2,651 bytes |
| Machine code | 5,932 bytes |
| Everything else, BASIC included | 10,452 bytes |
| Instructions | 2,715 |
| Commented | 1,236, 45.5% |
| Routines and labels | 247 |
| sha1 of the dump | `c73d4c27aa2b0fb946e398323bd67d9e53c4f9ef` |

The listing reassembles into **the same cartridge, byte for byte**. The program as text is in `src/scopeon.bas`.

Of the comments in the code, in Spanish, 115 are written by hand; the rest say which variable, which enemy field or which register is touched. All 48 lines of BASIC are explained.

## Who does what

The BASIC provides the title sequence and its music. The whole game is machine code: `juega` (0x8B15), which doesn't come back until the ships run out.

## Two groups, seven routines

Each wave picks two kinds of enemy, and `clase_de_enemigo` gives the routine and the drawings for each. On every turn the game jumps first to one group's routine and then to the other's. The fourteen things that can fly at once are eight enemies and six meteors.

## The curves

They aren't calculated. There are tables of how far to move at each step: twenty curves for coming down, sixteen for diving and the Bombet's loop, which has 207 steps.

## The shots aren't sprites

Shots, bombs and stars are drawn **dot by dot** on the screen and wiped on the next turn. That leaves the sprites for the ship and the enemies.

## What has been checked

- Four whole games, with the keys on our emulator, up to wave 29.
- From 30 to 49, only read in the table.
- We have not played with a joystick.
- It has not been tried on a real MSX.
