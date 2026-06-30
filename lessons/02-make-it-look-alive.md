# 🦖 Lesson 2 — Make It Look Alive

In Lesson 1 we had a blocky dinosaur that slid around like a fridge on wheels.
In this lesson we give it a real **theropod** shape (the classic T-rex / raptor
body plan) and then bring it to life with **procedural animation** — animation
made entirely from code and a little math. No fancy 3D animation software!

> **Try it first.** Run `./play.sh` and walk around. Watch the legs stride, the
> tail swish, the body bob, and — when you stand still — the slow breathing.

---

## 1. Building a dinosaur out of "bones"

A real dinosaur body isn't a single blob — it's parts connected at **joints**:
hips, a neck, a tail base. So we built ours the same way, using **pivot nodes**
(empty `Node3D`s that act like joints). Open `scenes/Dinosaur.tscn` and look at
the tree under `Model`:

```
Model
├── Body            ← the chest/belly. Head & tail hang off it.
│   ├── HeadPivot   ← the neck joint: turn this to nod or look around
│   │    └── neck, head, snout, jaw, teeth, two eyes, brows
│   └── TailPivot   ← the tail joint: turn this to swish the tail
│        └── three tail segments, getting smaller toward the tip
├── HipLeft         ← left hip joint: turn this to swing the leg
│    └── thigh, shin, foot, toe claws
└── HipRight        ← right hip joint
```

The trick: if you rotate a **pivot**, everything attached to it moves together,
just like rotating your shoulder swings your whole arm. That's exactly how the
legs and tail will move.

The shapes themselves are simple **capsules** (rounded tubes) and **boxes**.
Capsules look far more like muscle and bone than plain boxes — that one change
is most of why it now reads as a dinosaur.

> 🧠 This whole model was created by a small Python script
> (`tools`-style generators are common in real game studios) so that all the 3D
> angles were calculated perfectly. You don't need it to play — the finished
> dinosaur is saved right in `Dinosaur.tscn`.

---

## 2. The secret ingredient: the sine wave

Walking is a **back-and-forth** motion: a leg goes forward, then back, then
forward again, over and over. Mathematics has a perfect tool for smooth
back-and-forth: the **sine wave**, written `sin()`.

As a number (we call it the *phase*) keeps growing, `sin(phase)` slides
smoothly between **-1 and +1** and back, forever:

```
 sin:  0 → +1 → 0 → -1 → 0 → +1 → ...   (smooth, never jerky)
```

If we tie a leg's angle to `sin(phase)`, the leg swings forward and back all by
itself. Tie the *other* leg to `-sin(phase)` and it does the opposite — exactly
like real walking. That's the heart of `scripts/DinoAnimator.gd`.

---

## 3. Reading `scripts/DinoAnimator.gd`

This script lives on the `Model` node. Every frame it:

1. **Checks how fast we're moving** by peeking at the dinosaur's `velocity`.
2. **If walking:** advances the `phase` (faster when we move faster), then uses
   `sin(phase)` to
   - swing the two legs in opposite directions,
   - swish the tail and tip the head to balance,
   - bounce the body up on each footstep (`absf()` gives *two* bounces per
     cycle — one per foot).
3. **If standing still:** gently eases every part back to a resting pose and
   adds a slow up-and-down "breathing" bob, so the dinosaur never looks frozen.

The numbers at the top (`step_speed`, `step_swing`, `sway_amount`, `bob_height`)
are `@export`ed, so you can tweak them live in the editor's Inspector.

---

## 4. 🛠️ Challenges

1. **Big strides.** Raise `step_swing` to `1.2`. The legs now take huge dramatic
   steps. Lower it to `0.2` for a nervous shuffle.
2. **Happy tail.** Crank `sway_amount` to `0.9` — the tail swishes like an
   excited dog. 
3. **Boing!** Set `bob_height` to `0.4`. Your dinosaur now bounces down the
   field like it's on a pogo stick.
4. **Speed-walker.** Lower `step_speed` to `0.5`, then raise it to `4.0`. Notice
   how the leg speed matches how fast the dino travels either way.
5. **Calm or jittery breathing.** Find the line with `sin(_phase) * 0.02` in the
   "standing still" part and change `0.02` to `0.1`. Now it takes big breaths.

> ⭐ **Bonus:** Make the head bob up and down while walking (not just sway side
> to side). Hint: add a line that sets `head.rotation.x = absf(swing) * 0.1`.

---

## 5. What we learned

- Characters are built from **pivots (joints)**; rotating a pivot moves
  everything attached to it.
- **Procedural animation** turns math (`sin`) into lifelike motion — no
  animation files needed.
- Driving the animation from the character's **speed** keeps the legs and the
  movement perfectly in sync.
- Small, friendly **capsules** beat plain boxes for making things look organic.

**Next up:** [Lesson 3](03-a-real-world.md) — turn the flat green field into a
real world with hills, trees, and water to explore. (Coming soon!)
