# Basket Master Executive Version - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Basket Master Executive Version** (Dinamic, 1987) for the MSX, a tape with the loading screen, the drawings and the game.

- **100 %** of the binary explained: 12,659 bytes of code and 35,607 of named data; not one byte unassigned.
- **51.6 %** of the instructions commented, 818 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The formula of the shot, with its map: [THE RULES](docs/THE-RULES.md). The play that won 96 matches out of 96: [HOW TO WIN EVERY TIME](docs/HOW-TO-WIN.md).
- The bit that will not let you play, the three-pointers under the hoop and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/BasketMasterExecutive-disassembly/>
(in Spanish: <https://antxiko.github.io/BasketMasterExecutive-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `basketexec.tsx` (sha1 `59312bee...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
