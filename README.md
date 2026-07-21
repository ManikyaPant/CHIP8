# CHIP-8 Emulator

A CHIP-8 interpreter/emulator written in C++ with SDL2 for graphics and input handling.

CHIP-8 is an interpreted programming language from the mid-1970s, originally designed for the COSMAC VIP and Telmac 1800 microcomputers. It was meant to make game development easier on those machines. Today it's mostly used as a beginner-friendly way to get into emulator development since the instruction set is small (35 opcodes) and the architecture is straightforward.

## What's implemented

- Full 35-opcode instruction set
- 64×32 monochrome display (scaled up via SDL2)
- 16-key hex keypad mapped to your keyboard
- Delay and sound timers
- Sprite drawing with collision detection
- Fontset (built-in hex digit sprites 0–F)
- Configurable cycle speed and display scale from the command line

Opcode dispatch uses a function pointer table approach rather than a big switch statement, which keeps things clean and fast.

## Dependencies

- A C++ compiler with C++11 support (g++ works fine)
- SDL2
- SDL2_image

On Debian/Ubuntu:

```bash
sudo apt-get install libsdl2-dev libsdl2-image-dev
```

## Building

```bash
make
```

That's it. Produces an executable called `test`.

To clean up object files and the binary:

```bash
make clean
```

## Running

```bash
./test <Scale> <Delay> <ROM>
```

- **Scale** — multiplier for the display window (e.g., `10` gives you a 640×320 window)
- **Delay** — milliseconds between cycles, controls emulation speed (try `1` to start)
- **ROM** — path to a `.ch8` ROM file

Example:

```bash
./test 10 1 "Blitz [David Winter].ch8"
```

A few ROMs are included in the repo to get started:
- `Airplane.ch8`
- `Blitz [David Winter].ch8`
- `Shooting Stars [Philip Baltzer, 1978].ch8`

You can find tons more CHIP-8 ROMs online — most of the classic ones are public domain.

## Keypad mapping

CHIP-8 has a 16-key hex keypad (0–F). Here's how it maps to your keyboard:

```
CHIP-8 Key    Keyboard
----------    --------
1 2 3 C       1 2 3 4
4 5 6 D       Q W E R
7 8 9 E       A S D F
A 0 B F       Z X C V
```

Press **Escape** to quit.

## Project structure

```
Chip8.h       — class declaration, register/memory layout, function pointer tables
Chip8.cpp     — opcode implementations, ROM loader, main cycle loop
test.cpp      — Platform class (SDL2 window, rendering, input handling)
main.cpp      — entry point, argument parsing, main emulation loop
Makefile      — build config
*.ch8         — sample ROMs
```

## How it works (briefly)

The CHIP-8 has 4KB of memory, 16 general-purpose 8-bit registers (V0–VF), a 16-bit index register, a program counter, and a 16-level stack. Programs are loaded starting at address `0x200` (the first 512 bytes are reserved for the interpreter itself and the built-in font).

Each cycle, the emulator fetches a 2-byte opcode from memory, decodes it through the function pointer table, executes the corresponding instruction, and then decrements the timers if they're active. The display is updated through SDL2 whenever a draw instruction fires.

## Resources
- [CHIP-8 on Wikipedia](https://en.wikipedia.org/wiki/CHIP-8)
