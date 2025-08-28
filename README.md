# Retro DOS Analog Clock

A 16-bit x86 assembly program that displays a decorative analog clock face in DOS text mode. Creates a vintage-style clock display with a humorous "battery empty" message, demonstrating classic DOS programming techniques.

## What it does (high level)

This program creates a text-mode analog clock display that:

- **Clears the screen** and displays a Finnish message: "PATTERI LOPPU, VAIHDA PATTERI!!!" (Battery empty, change battery!)
- **Draws a bordered clock face** using ASCII box-drawing characters
- **Places hour markers** at the 12, 3, 6, and 9 o'clock positions
- **Shows static clock hands** positioned to display approximately 6:15
- **Waits for user input** and exits when any key is pressed

The program is more of a decorative display than a functional timepiece, serving as an educational example of text-mode graphics programming in assembly language.

## Requirements

### Development Tools

**Assembler and Linker:**
- **Turbo Assembler (TASM) 5.0** - for assembling the source code
- **Turbo Linker (TLINK)** - for linking object files into executable

### Runtime Environment

- **DOSBox** (recommended) - DOS emulator for modern systems
- **FreeDOS** or **MS-DOS** - on real hardware or virtual machine
- Standard 80×25 text mode display
- CP437 character set support for box-drawing characters

### System Requirements

- 16-bit real-mode DOS environment
- Minimal memory requirements (uses small memory model)
- VGA or compatible text display adapter
- Keyboard input support

## Quick Setup with DOSBox

1. **Prepare development environment:**
   ```
   C:\dos\
   ├── bin\          (TASM.EXE and TLINK.EXE)
   └── src\          (clock.asm source file)
   ```

2. **Launch DOSBox and setup:**
   ```bat
   mount c c:\dos
   c:
   set path=c:\bin
   ```

3. **Build the program:**
   ```bat
   cd \src
   tasm clock.asm
   tlink clock.obj
   ```
   This creates `CLOCK.EXE`

4. **Run the clock:**
   ```bat
   clock
   ```

## Expected Behavior

When executed, the program will:
- Display the "battery empty" message at the top
- Draw a rectangular border around the screen
- Place distinctive hour markers at cardinal positions
- Draw two intersecting "hands" showing a fixed time
- Wait for any keypress before exiting to DOS

## Program Features

**Visual Elements:**
- **Message display** in Finnish about battery replacement
- **Rectangular border** using box-drawing characters
- **Hour markers** at 12, 3, 6, and 9 o'clock positions
- **Clock hands** showing approximately quarter past six

**Technical Features:**
- Uses BIOS video interrupts (INT 10h) for display
- Employs DOS functions (INT 21h) for text output and keyboard input
- Implements macro-based code organization
- Demonstrates text-mode cursor positioning

## Troubleshooting

**Build Issues:**
- Ensure TASM and TLINK are in your PATH or use full paths
- Verify you're using TASM 5.0 or compatible version
- Check that source file uses correct line endings for DOS

**Runtime Issues:**
- **Garbled characters**: Ensure CP437 character set support in DOSBox
- **No display**: Verify DOSBox is in text mode (not graphics mode)
- **Program exits immediately**: May need to press a key; check keyboard input

**DOSBox Configuration:**
- Default settings should work perfectly
- Ensure `machine=svga_s3` or compatible for text mode
- No special CPU or memory configuration required

## Educational Value

This program demonstrates:
- **16-bit x86 assembly programming** fundamentals
- **BIOS video services** for text mode manipulation
- **DOS system calls** for I/O operations
- **Macro programming** in assembly language
- **Text-mode graphics** using ASCII characters
- **Real-mode memory management** concepts

Perfect for learning about:
- Low-level DOS programming
- Assembly language structure and syntax
- BIOS and DOS interrupt usage
- Retro computing techniques

## Character Set Requirements

The program uses CP437 (DOS) box-drawing characters:
- `═` (205) - horizontal double line
- `║` (186) - vertical double line  
- `─` (196) - horizontal single line
- `│` (179) - vertical single line
- `█` (219) - solid block
- `▀` (223) - upper half block

These display correctly in DOSBox with default settings.

## License

Educational/demonstration code. Add appropriate license if redistributing.
