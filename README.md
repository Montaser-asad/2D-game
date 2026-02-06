*This project has been created as part of the 42 curriculum by masad.*

# ♟️ chess2.0

A chess-themed 2D tile game built in C with the MiniLibX graphics library.

---

## 📖 Description

**chess2.0** is a 2D puzzle game developed as part of the 42 school curriculum. The player navigates a tile-based map, collects all items, and reaches the exit. The project focuses on graphics programming, event handling, and pathfinding validation — all written in pure C.

---

## 🎮 Gameplay

- Move the player using **W A S D** or **Arrow Keys**
- Collect all **collectibles** (`C`) on the map
- Reach the **exit** (`E`) once all collectibles are gathered
- The move counter is displayed in the terminal and on the game window
- Press **ESC** or **Q** to quit

---

## 🗺️ Maps

Maps are `.ber` files located in `src/maps/`. The game ships with 5 stages of increasing difficulty:

| Map | File | Collectibles | Difficulty |
|-----|------|:------------:|------------|
| 1 | `map1.ber` | many | 🟢 Open arena |
| 2 | `map2.ber` | 1 | 🟢 Simple spiral |
| 3 | `map3.ber` | 3 | 🟡 Branching paths |
| 4 | `map4.ber` | 3 | 🟠 Tight corridors |
| 5 | `map5.ber` | 4 | 🔴 Final challenge |

## Want to creat your own map ??
### Map Rules

A valid map must:
- Be **rectangular** and **enclosed by walls** (`1`)
- Contain exactly **1 player** (`P`), **1 exit** (`E`), and **at least 1 collectible** (`C`)
- Use only these characters: `0` (empty), `1` (wall), `C`, `E`, `P`
- Have a **valid path** from the player to all collectibles and the exit

---

## 🏗️ Project Structure

```
chess2.0/
├── Makefile              # Build system
├── README.md
├── chess2.0.c            # Main entry point (parse & main)
└── src/
    ├── chess2.0.h        # Header file (structs, prototypes, defines)
    ├── chess2.0_utils.c  # Error handling, file I/O, map utilities
    ├── chess2.0_utils2.c # Game logic, movement, tile selection
    ├── chess2.0_utils3.c # Map validation (flood fill, close_game)
    ├── check_map.c       # Map parsing & validation
    ├── start_game.c      # MLX init, image loading, rendering, input
    ├── imgs/             # XPM sprite assets
    │   ├── Player.xpm / Player_L.xpm / Player_R.xpm
    │   ├── Wall.xpm / Tiles.xpm
    │   ├── Collectible.xpm
    │   └── Exit.xpm / Exit_C.xpm
    ├── maps/             # Game maps (.ber files)
    ├── libft/            # Custom C library (libft + ft_printf + GNL)
    └── minilibx-linux/   # MiniLibX graphics library
```

---

## 🛠️ Compilation

Make sure you have the required dependencies installed:
- **gcc** (or cc)
- **make**
- **X11 development libraries** (`libx11-dev`, `libxext-dev` on Debian/Ubuntu)

Then compile:

```bash
make        # Build the project
make clean  # Remove object files
make fclean # Remove object files and executable
make re     # Full rebuild
```

---

## 🚀 How to Play

```bash
./chess2.0 src/maps/map1.ber
```

Replace `map1.ber` with any map file (`map1.ber` through `map5.ber` or your own map :D).

### Controls

| Key | Action |
|-----|--------|
| `W` / `↑` | Move up |
| `A` / `←` | Move left |
| `S` / `↓` | Move down |
| `D` / `→` | Move right |
| `ESC` / `Q` | Quit game |

---

## 📚 Resources

- [MiniLibX Documentation](https://harm-smits.github.io/42docs/libs/minilibx)
- [42 School Subject PDF](https://github.com/42Paris/subject/blob/master/so_long/subject.pdf)
- [X11 Documentation](https://www.x.org/releases/current/doc/libX11/libX11/libX11.html)
- [C Programming Reference](https://en.cppreference.com/w/c)

---

## 📝 Additional Information

- The project uses a custom implementation of standard C library functions (see `src/libft/`)
- Maps are located in `src/maps/`
- Sprite assets are XPM files in `src/imgs/`
