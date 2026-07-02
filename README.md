# 🦕 Road of Titans

**An open-source project that teaches kids how to build a dinosaur survival
game — inspired by [Path of Titans](https://pathoftitans.com/) — one small,
fun lesson at a time.**

We don't try to copy the real game (a giant studio spent years on that!).
Instead we learn the *ideas* behind it by building our own version from
scratch: a dinosaur you control, a world to roam, hunger and growth, and —
much later — other players to meet. Every lesson adds one new piece you can
see, play, and change.

- **Engine:** [Godot 4](https://godotengine.org/) — free, open-source, and
  beginner-friendly.
- **Language:** GDScript — reads almost like English and is great for learning.
- **Runs on:** Linux (this project is set up and tested on Ubuntu with an
  NVIDIA GTX 1080). It also works on Windows and macOS with the matching
  Godot download.

---

## ▶️ How to play it right now

From this folder, in a terminal:

```bash
./play.sh          # play the game
./play.sh --editor # open the Godot editor to look inside and change things
```

If it says the engine is missing, download it once with:

```bash
./tools/get-godot.sh
```

**Controls:** `W A S D` to move, hold `Shift` to run, `Space` to jump,
`Tab` to **switch which dinosaur you're playing** (try the giant Brachiosaurus!).

---

## 🧭 The roadmap (our milestones)

We build the game in stages. Each one is a real, playable step forward.

| # | Milestone | What you'll learn | Status |
|---|-----------|-------------------|--------|
| 1 | **Your first dinosaur** — walk, run & jump around a world | Scenes, nodes, input, movement, cameras | ✅ Done |
| 2 | **Make it look alive** — striding legs, swishing tail, breathing | Procedural animation, sine waves, pivots | ✅ Done |
| 3 | **A real world** — rolling hills, lakes, snow peaks & trees | Procedural terrain, noise, meshes | ✅ Done |
| 4 | Survival! — hunger & thirst bars, eating, drinking | Game state, UI, timers | ⬜ Next |
| 5 | Grow up — start small, grow into a giant | Variables, scaling, save data | ⬜ |
| 6 | Other creatures — plant-eaters & hunters with simple AI | AI behavior, navigation | ⬜ |
| 7 | Sounds & feel — footsteps, roars, music | Audio, polish | ⬜ |
| 8 | Play together — two dinosaurs over the network | Multiplayer basics | ⬜ |

> The roadmap can change! It's *your* game. These are suggestions, not rules.

---

## 📚 Lessons

Step-by-step guides live in the [`lessons/`](lessons/) folder. Start here:

- **[Lesson 1 — Your First Dinosaur](lessons/01-your-first-dinosaur.md)**
- **[Lesson 2 — Make It Look Alive](lessons/02-make-it-look-alive.md)**
- **[Lesson 3 — A Real World](lessons/03-a-real-world.md)**

Each lesson explains what we built, *why* it works, and gives you little
challenges to try. The best way to learn is to **change a number, press Play,
and see what happens.** You can't break anything!

---

## 🗂️ What's in this folder

```
RoadofTitans/
├── project.godot        ← settings for the whole game (name, keys, start scene)
├── play.sh              ← run the game
├── icon.svg             ← the little game icon
├── scenes/              ← the "things" in our game, saved as files
│   ├── Main.tscn        ← the world: ground, sky, sun, camera, dinosaurs, HUD
│   ├── Dinosaur.tscn    ← the player theropod (T-rex/raptor shape)
│   ├── Brachiosaurus.tscn ← the giant long-necked sauropod
│   └── Tree.tscn        ← a simple tree (planted all over the world)
├── scripts/             ← the code that makes things move and think
│   ├── Dinosaur.gd      ← steers a dinosaur with the keyboard (used by both)
│   ├── DinoAnimator.gd  ← walk/idle animation for the theropod
│   ├── BrachiosaurusAnimator.gd ← walk/idle animation for the sauropod
│   ├── CharacterSwitcher.gd ← Tab to switch which dinosaur you control
│   ├── Terrain.gd       ← builds the hills, lakes & trees from noise
│   └── CameraRig.gd     ← the camera that smoothly follows your dinosaur
├── lessons/             ← the learning guides (read these!)
└── tools/               ← the Godot engine + a script to download it
```

**A "scene"** in Godot is just a saved thing made of smaller parts ("nodes").
The dinosaur is a scene. The whole world is a scene that *contains* the
dinosaur scene. Building big things out of small reusable things is the
heart of game programming.

---

## 💡 Tips for grown-ups & teachers

- Aim for one milestone per sitting. Celebrate each "it works!" moment.
- Encourage tinkering: the `@export` numbers at the top of each script show
  up in the editor and are safe to change live.
- If something breaks, the Godot editor's bottom panel shows a clear error
  message with the file and line number — read it together; it's a skill.
- This repo is open source. Fork it, remix it, and share what your kids make.

## 📜 License

This educational project is released under the MIT License (see `LICENSE`).
Path of Titans is a trademark of Alderon Games; this project is an
independent, non-commercial learning tool and is not affiliated with them.
