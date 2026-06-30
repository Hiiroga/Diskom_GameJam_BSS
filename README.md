# Beyond the Sound and Sight

> A 2-player cooperative puzzle-platformer where two players with different disabilities must work together to overcome what neither can perceive alone.

---


## About

**Beyond the Sound and Sight** is a game built with **Godot 4.5** that explores the theme of complementary perception. One player is **Blind** — they cannot see certain elements of the world. The other is **Deaf** — they cannot hear audio cues that reveal hidden dangers or paths. Together, they must communicate and cooperate to navigate each level.

---

## Gameplay

The game is designed for **2 players on the same keyboard**.

| | Player 1 (Blind) | Player 2 (Deaf) |
|---|---|---|
| Move Left | `A` | `←` Arrow |
| Move Right | `D` | `→` Arrow |
| Jump | `W` | `↑` Arrow |
| Interact | `F` | `Enter` |

- **Pause:** `Esc`

Each player perceives a different layer of the game world. Cooperation and communication between the two players is key to progressing through the levels.

---

## Built With

- **Engine:** [Godot 4.5](https://godotengine.org/)
- **Language:** GDScript (79.5%) + GDShader (20.5%)
- **Resolution:** 720 × 320 (viewport stretched)

---

## Project Structure

```
Beyond-the-Sound-and-Sight/
├── Asset/          # Game assets (audio, etc.)
├── Background/     # Background visuals
├── Font/           # Typography assets
├── GAME EXE/       # Exported executable
├── Levels/         # Level scenes
├── Player/         # Player scenes and logic
├── Scene/          # Game scenes
├── Script/         # GDScript files
├── Shader/         # GDShader visual effects
├── Sprite/         # Sprite assets
├── SpriteFix/      # Corrected/updated sprites
├── Title/          # Title screen assets
├── project.godot   # Godot project configuration
└── pause.gd        # Pause menu script
```

---

## How to Run

### Play the Game
Navigate to the `GAME EXE/` folder and run the executable directly — no installation needed.

### Open in Godot Editor
1. Download and install [Godot 4.5](https://godotengine.org/download/)
2. Clone this repository:
   ```bash
   git clone https://github.com/Hiiroga/Beyond-the-Sound-and-Sight.git
   ```
3. Open Godot, click **Import**, and select the `project.godot` file
4. Press **F5** to run the project

---

## Contributors

- **Hiiroga** — Lead Developer

---

## License

This project does not currently specify a license. Please contact the author before using or distributing any assets or code.
