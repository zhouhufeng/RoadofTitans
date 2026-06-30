# 🦕 Lesson 1 — Your First Dinosaur

Welcome! In this very first lesson we make a dinosaur you can walk, run, and
jump around a small world. By the end you'll understand the building blocks
that *every* 3D game is made of.

> **Try it first.** From the project folder run `./play.sh`, then use
> **W A S D** to move, hold **Shift** to run, and tap **Space** to jump.
> Got a green dino running around? Great — now let's see how it works.

---

## 1. The big idea: scenes and nodes

In Godot, everything is built from **nodes**. A node is one small thing with
one job:

- a `Camera3D` node shows the picture,
- a `DirectionalLight3D` node is the sun,
- a `MeshInstance3D` node draws a shape like a box.

When you put nodes together and save them, you get a **scene**. Think of a
scene like a LEGO model and nodes like the individual bricks.

We made **two** scenes:

| Scene | It is... | Made of nodes like... |
|-------|----------|------------------------|
| `scenes/Dinosaur.tscn` | the dinosaur | a body, head, tail, legs, eyes |
| `scenes/Main.tscn` | the whole world | ground, sky, sun, camera, *and the dinosaur* |

Notice the world scene *contains* the dinosaur scene. That reuse is a
superpower: later we can drop ten dinosaurs into the world without rebuilding
each one.

---

## 2. How the dinosaur is built

Open `scenes/Dinosaur.tscn` in the editor (`./play.sh --editor`, then
double-click it in the bottom-left **FileSystem** panel). The top node is a
**`CharacterBody3D`**. That's Godot's special node for "a thing the player
steers." It already knows how to walk along the ground and bump into walls.

Under it are two children:

- **`CollisionShape3D`** — an invisible capsule that is the dino's "solid"
  body. It's what the ground pushes against so the dino doesn't fall through.
- **`Model`** — a plain holder node with all the *visible* blocks parented to
  it (body, head, tail, two legs, two eyes). Right now our dino is blocky and
  cute. In Lesson 2 we'll swap in a real dinosaur model.

> 🧠 **Why keep the collision and the model separate?** Because they do
> different jobs. The collision shape is for *physics* (what's solid); the
> model is for *looks*. Keeping them apart means we can make the dino prettier
> later without touching how it moves.

---

## 3. How the dinosaur moves: `scripts/Dinosaur.gd`

A **script** is the code attached to a node that gives it behavior. Open
`scripts/Dinosaur.gd`. It's heavily commented, but here's the story:

1. **Read the keys.** `Input.get_vector(...)` turns W/A/S/D into a little
   direction arrow.
2. **Choose a speed.** Walk normally, or run if Shift is held.
3. **Apply the speed** to the body's `velocity` (how fast it's moving).
4. **Gravity & jumping.** When on the ground, Space launches us up; in the
   air, gravity pulls us back down.
5. **Turn to face the way we walk**, smoothly.
6. **`move_and_slide()`** — one magic line that moves the body and handles
   bumping into things.

The numbers at the very top — `walk_speed`, `jump_strength`, `gravity`, and
friends — have `@export` in front of them. That means they show up in the
editor's **Inspector** so you can change them with a slider, no code needed.

---

## 4. The camera: `scripts/CameraRig.gd`

A game needs eyes. Our `Camera3D` has a small script that, every frame:

- works out where it *wants* to be (above and behind the dino), and
- **glides** there instead of snapping, so the view feels smooth, and
- always **looks at** the dinosaur.

Open `scripts/CameraRig.gd` and find `offset` and `follow_speed`. Those
control how far back the camera sits and how quickly it catches up.

---

## 5. 🛠️ Challenges — change a number, press Play!

You can't break anything. After each change, run `./play.sh` and see what
happened.

1. **Speedy dino.** In `Dinosaur.gd`, change `walk_speed` from `6.0` to `15.0`.
   Too fast? Try `3.0`. What feels best?
2. **Moon jump.** Lower `gravity` to `6.0` and raise `jump_strength` to `12.0`.
   Now you're bouncing like you're on the moon!
3. **Lazy camera.** In `CameraRig.gd`, set `follow_speed` to `1.5`. The camera
   now lags lazily behind. Then try `15.0` for a snappy, glued-on feel.
4. **Bird's-eye view.** Change the camera `offset` to `Vector3(0, 20, 1)` to
   look almost straight down. Change it back when you're done.
5. **Recolor your dino.** Open `scenes/Dinosaur.tscn`, click the `Body` node,
   and in the Inspector find the material's **Albedo Color**. Make your dino
   blue, orange, rainbow — whatever you like!

> ⭐ **Bonus challenge:** Add a third eye, or a second tail. Hint: in the
> editor, right-click a body part → **Duplicate**, then move it with the arrows
> in the 3D view.

---

## 6. What we learned

- Games are made of **nodes** grouped into **scenes**, and scenes can contain
  other scenes.
- A **`CharacterBody3D`** + a **script** + `move_and_slide()` gives us a
  controllable character.
- **Input → velocity → move** is the loop behind almost every game character.
- `@export` numbers let us tweak the game without touching code.

**Next up:** [Lesson 2](02-make-it-look-alive.md) — give our dino a real model
and a walking animation so it truly looks alive. (Coming soon!)
