# Lo que se quedó dentro

## El código fuente del autor

En `trozo_de_codigo_fuente` (0xAF63) no hay datos del juego: hay **texto**. Son unas líneas del programa de Takeshi Miyaji, en ensamblador, tal como las escribió:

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

Son las de `prepara_demo` (0x91A9), y casan una a una. Gracias a ellas sabemos cómo llamaba él a tres variables:

| Su nombre | Dirección | Qué es |
|---|---|---|
| SHIPY | EA0E | La línea de la nave |
| SHIPX | EA0D | La columna de la nave |
| TMHIND | EA1F | Lo poco que disparan los enemigos |

## Una lista de programas

En `resto_de_ordenes` (0x8AEA) pone `editor,scedt,assem,d`. Parecen los nombres de las herramientas con las que lo hizo: un editor, otro de pantallas y un ensamblador. Esto último lo suponemos nosotros.

## Quién es Takeshi Miyaji

Así se llama uno de los fundadores de **Game Arts**, la casa de Thexder y Silpheed, que salió de gente de ASCII. Creemos que es la misma persona, pero no lo hemos podido confirmar.

## El mismo anagrama que Pairs

El arranque, con el nombre de ASCII saliendo de una pantalla que se llena de tinta, es el mismo de [Pairs](https://antxiko.github.io/Pairs-disassembly/es/).
