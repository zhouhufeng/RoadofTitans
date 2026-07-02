# 🌄 Lesson 3 — A Real World

Our dinosaurs were roaming a flat green pancake. In this lesson we grow a whole
landscape for them: **rolling hills, lakes in the valleys, snowy peaks, and
forests** — all created by code from "noise." We also meet a second dinosaur,
the giant **Brachiosaurus**, and learn to **switch** between them.

> **Try it first.** Run `./play.sh`. Explore the hills, walk down to a lake,
> then press **Tab** to jump into the Brachiosaurus and stomp around as a giant.

---

## 1. Hills from noise

How do you make natural-looking hills without drawing every one by hand? With
**noise** — smooth, random bumps. Godot has `FastNoiseLite` built in. Ask it for
a value at any point `(x, z)` and it returns a smooth number. Use that number as
the **height** of the ground there, and you instantly get gentle hills and
valleys.

`scripts/Terrain.gd` does exactly this. Its most important function is tiny:

```gdscript
func height_at(world_x, world_z):
    var n = _noise.get_noise_2d(world_x, world_z)  # smooth value -1..1
    return amplitude * (n * 0.5 + 0.5)             # turned into a height
```

Everything else uses it: the land mesh, the tree planting, and even dropping the
dinosaurs onto the surface all ask `height_at()` where the ground is.

---

## 2. Building a mesh out of points

A 3D shape is really just a lot of points ("vertices") joined into triangles.
`Terrain.gd` walks a big grid, lifts each point to its `height_at`, gives it a
**colour**, and joins neighbours into triangles with a `SurfaceTool`.

Two bugs we hit while building it are great lessons themselves:

- **Winding order.** Triangles have a front and a back. If you list their
  corners the wrong way round, every triangle faces *down*, gets hidden, and you
  can see straight through the ground! Corners must go counter-clockwise as seen
  from above.
- **Colour space.** Colours you set on vertices are treated as "linear," but the
  colours we normally type are "sRGB." Without converting
  (`.srgb_to_linear()`), the whole land looked washed-out and pale.

The land is coloured by height: sandy near the water, green grass on the hills,
grey rock higher up, and white snow on the peaks.

---

## 3. Lakes and forests

**Water** is just a big flat blue see-through square (`PlaneMesh`) placed at a
certain height. Anywhere the land dips below that height, the square covers it —
instant lakes and ponds, no extra work.

**Trees** are scattered by `_plant_trees()`: it picks random spots, asks
`height_at()` for the ground height, skips anywhere too wet (in a lake) or too
high (snowy peaks), and plants a `Tree.tscn` there at a random size and spin so
no two look identical.

---

## 4. Two dinosaurs, one player: switching

Meet the **Brachiosaurus** (`scenes/Brachiosaurus.tscn`) — a huge sauropod with
four pillar legs, a towering neck, and a long tail. It uses the *same* movement
script as the theropod, just slower and heavier.

`scripts/CharacterSwitcher.gd` lets you press **Tab** to change which dinosaur
you steer — like choosing your creature in Path of Titans. Only one dinosaur is
"controlled" at a time; the camera follows whoever that is (and pulls back
further for the giant). The others simply stand and breathe.

> 🧠 A neat detail: because both dinosaurs share one controller script, adding a
> *third* playable dinosaur later is mostly just building its model.

---

## 5. 🛠️ Challenges

Open `scripts/Terrain.gd` and change the `@export` numbers at the top:

1. **Mountains!** Raise `amplitude` to `90`. Now the hills are towering
   mountains. Lower it to `10` for gentle meadows.
2. **A flooded world.** Raise `water_level` to `28`. The valleys become a great
   sea with island hilltops. Lower it to `2` to drain the lakes.
3. **A dense jungle.** Change `tree_count` to `600`. Careful — too many can slow
   things down; find the number your computer likes.
4. **A different land.** Change the noise `seed` (in `_ready`) from `1337` to any
   number. You get a completely new, but equally natural, world.
5. **New paint.** In `_colour_for`, change the grass colour to something wild.
   A purple alien world? A red desert?

---

## 6. What we learned

- **Noise** turns simple math into natural-looking hills, and one `height_at()`
  function keeps the land, trees, and creatures all in agreement.
- 3D surfaces are **vertices joined into triangles** — and triangle **winding**
  and **colour space** really matter.
- Big features can be cheap: a single flat plane makes all our **water**.
- Sharing one controller lets many creatures be **playable** with almost no
  extra code.

**Next up:** [Lesson 4](04-survival.md) — hunger and thirst, eating and
drinking: the survival heart of the game. (Coming soon!)
