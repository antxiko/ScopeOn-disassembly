# What was left inside

## The author's source code

In `trozo_de_codigo_fuente` (0xAF63) there is no game data: there is **text**. It is a few lines of Takeshi Miyaji's program, in assembly, just as he wrote them:

```
LD A,0F4H
    CALL FILVRM

    LD HL,0E800H
    LD DE,0E801H
    LD BC,017EH
    LD (HL),0
    LDIR
    LD A,168
    LD (SHIPY),A
    LD A,111
    LD (SHIPX),A
    LD A,230
    LD (TMHIND),A
```

They are the ones in `prepara_demo` (0x91A9), and they match one by one. Thanks to them we know what he called three variables:

| His name | Address | What it is |
|---|---|---|
| SHIPY | EA0E | The line of the ship |
| SHIPX | EA0D | The column of the ship |
| TMHIND | EA1F | How seldom the enemies fire |

## A list of programs

In `resto_de_ordenes` (0x8AEA) it says `editor,scedt,assem,d`. They look like the names of the tools it was made with: an editor, a screen editor and an assembler. That last part is our guess.

## Who Takeshi Miyaji is

That is the name of one of the founders of **Game Arts**, the makers of Thexder and Silpheed, which came out of people from ASCII. We believe he is the same person, but we have not been able to confirm it.

## The same logo as Pairs

The start-up, with the ASCII name appearing on a screen that fills with ink, is the same as in [Pairs](https://antxiko.github.io/Pairs-disassembly/).
