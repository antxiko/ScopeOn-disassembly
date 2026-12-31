# Scope On - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Scope On** (ASCII, 1983) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 5.932 bytes de código y 10.452 de datos con nombre; ni un byte sin asignar.
- **45,5 %** de las instrucciones comentadas, 247 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las 49 oleadas, con quién sale en cada una: [LAS OLEADAS](docs/es/LAS-OLEADAS.md).
- Cómo se mueve cada enemigo: [LOS ENEMIGOS](docs/es/LOS-ENEMIGOS.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/ScopeOn-disassembly/es/>
(en inglés: <https://antxiko.github.io/ScopeOn-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `scopeon.rom` (sha1 `c73d4c27...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
