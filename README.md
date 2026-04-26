# Pac-Man Assembly Game

A classic Pac-Man game developed from scratch in **x86 Assembly Language** using **MASM** and the **Irvine32 library**. This project demonstrates low-level systems programming, real-time input handling, and game logic design.

## 🎮 Features

- **Classic Gameplay**: Navigate Pac-Man through mazes, collect coins, and avoid ghosts.
- **Progressive Levels**: Three unique levels with increasing difficulty and different mechanics.
- **Ghost AI**: Ghosts with distinct behaviors including chasing and pathfinding.
- **Power-Ups & Mechanics**:
  - **Level 1**: Basic ghost chase.
  - **Level 2**: Power pellets allowing ghost elimination.
  - **Level 3**: Teleportation paths, faster ghosts, and life-increasing cherries.
- **Persistence**: High-score tracking stored persistently in files.
- **Audio**: Sound effects integrated using the Windows MultiMedia (Winmm) library.
- **UI/UX**: Full menu system, instructions, pause functionality, and a lives system (3 lives).

## 🕹️ Controls

| Key | Action |
|-----|--------|
| **W** | Move Up |
| **A** | Move Left |
| **S** | Move Down |
| **D** | Move Right |
| **P** | Pause Game |
| **X** | Exit Game |

## 🚀 How to Run

### Prerequisites
- **MASM (Microsoft Macro Assembler)**
- **Irvine32 Library**
- **Visual Studio** (recommended for building and debugging)

### Building the Project
1. Open the project in Visual Studio.
2. Ensure the **Irvine32** library is correctly linked in your project properties.
3. Build the solution (Ctrl + Shift + B).
4. Run the generated `.exe` file.

## 🛠️ Technical Details

- **Language**: x86 Assembly (Intel Syntax)
- **Library**: Irvine32.inc, Winmm.lib
- **Architecture**: Modular procedures with stack-based parameter passing.
- **Graphics**: Text-based console graphics with custom color handling.

## 📂 Project Structure

- `i22-1322_LAB10.asm`: Main source code containing the game logic.
- `pacpac.wav`: Sound effects for the game.
- `summary.txt`: Project overview and resume summary.

---
*Developed as part of the Computer Organization and Assembly Language (COAL) course.*
