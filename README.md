# Scope On - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Scope On** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 5,932 bytes of code and 10,452 of named data; not one byte unassigned.
- **45.5 %** of the instructions commented, 247 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The 49 waves, and who comes in each: [THE WAVES](docs/THE-WAVES.md).
- How each enemy moves: [THE ENEMIES](docs/THE-ENEMIES.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/ScopeOn-disassembly/>
(in Spanish: <https://antxiko.github.io/ScopeOn-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `scopeon.rom` (sha1 `c73d4c27...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
