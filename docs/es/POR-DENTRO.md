# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Programa en BASIC | 48 líneas, 2.651 bytes |
| Código máquina | 5.932 bytes |
| Todo lo demás, con el BASIC | 10.452 bytes |
| Instrucciones | 2.715 |
| Comentadas | 1.236, el 45,5 % |
| Rutinas y etiquetas | 247 |
| sha1 del volcado | `c73d4c27aa2b0fb946e398323bd67d9e53c4f9ef` |

El listado reensambla en **el mismo cartucho, byte a byte**. El programa en texto está en `src/scopeon.bas`.

De los comentarios del código, 115 están escritos a mano; el resto dicen qué variable, qué dato del enemigo o qué registro se toca. Las 48 líneas de BASIC van todas explicadas.

## Quién hace qué

El BASIC pone la presentación y su música. El juego entero es código máquina: `juega` (0x8B15), que no vuelve hasta que se acaban las naves.

## Dos grupos, siete rutinas

Cada oleada elige dos clases de enemigo, y `clase_de_enemigo` da de cada una su rutina y sus dibujos. En cada vuelta el juego salta primero a la de un grupo y luego a la del otro. Las catorce cosas que pueden volar a la vez son ocho enemigos y seis meteoros.

## Las curvas

No se calculan. Hay tablas con cuánto moverse en cada paso: veinte curvas de bajada, dieciséis de picado y el rizo del Bombet, que tiene 207 pasos.

## Los tiros no son sprites

Los tiros, las bombas y las estrellas se pintan **punto a punto** en la pantalla y se borran en la vuelta siguiente. Así los sprites quedan para la nave y los enemigos.

## Qué se ha comprobado

- Cuatro partidas enteras, con las teclas en nuestro emulador, hasta la oleada 29.
- De la 30 a la 49, solo leídas en la tabla.
- No hemos jugado con joystick.
- No está probado en un MSX de verdad.
