# Desk stand v2.1 — Acer Iconia One 10 (B3-A40), bare tablet

Custom exact-fit leaning stand. Layout facts verified from the official
spec sheet (258.4 × 167.15 × 9.15 mm, ~530 g) + the manual "Views"
diagram: charging micro-USB + 3.5 mm jack on ONE short edge (~mid
height); power/volume/mic + covered data-USB/microSD at the far end of
a long edge; rear camera ~26 mm from a short edge, mid-height; speaker
grilles flank the screen on the left/right bezels.

## v2.1 — why this version exists

**v1 was defective** (caught by the user, confirmed by rigid-body
kinematics): its chamfered front lip was a RAMP — gravity's moment acts
~35 mm behind the tablet's bottom-back corner, so the edge walked up
the chamfer and spilled forward off the stand. v1's "wedge pads" also
sat ~21 mm above the true back plane and never contacted.

## v2.1 — how it holds (script-verified statics)

The tablet leans back 62°; its bottom edge is a 9.15 mm facet tilted
28° off vertical; its lowest corner is the BACK-bottom corner B0.

1. **Catch chock** (block at x −3…+1, top 8.0): the facet plane passes
   exactly through the chock's top-rear edge → the edge rests on the
   chock like on a chisel. Blocks the down-slope slide (~2.2 N needed)
   and both pitch directions.
2. **Backrest ramps** at x 12–15 and 40–47: their top faces lie exactly
   on the back plane through the seated B0 → gravity's moment drives a
   backward-flat fall that presses the back INTO the ramps
   (self-stabilizing; ramps carry ~2.3 N). The CoM plumb line
   (x = 39.9) lands ON the ramp face before its rear edge (47).
3. Plate contact at B0 (~0.4 N residual).
4. All contacts under compression, forces 4.4 / 2.4 / 0.4 N — valid
   equilibrium; removal = straight up. Charger stays plugged in: both
   short edges remain open.

## Files

| file | print | notes |
|---|---|---|
| `full_base_slim.stl` | ×1 | **RECOMMENDED for Bambu P1S / A1** — one piece, 135 × 250 × 85 mm; fits the 256 mm bed; tablet overhangs the ends 4.2 mm/side; NO hardware |
| `base_left.stl` + `base_right.stl` | ×1 each | two-half variant for ≤ 220 mm beds, 3× M3 + CA glue |
| `full_base.stl` | ×1 | one-piece 266.4-wide variant (≥ 270 mm beds) |
| `stand.scad` | — | parametric source (`bambu_slim=true` → 250 mm variant) |

## Print settings

- PETG recommended (PLA fine indoors); 0.2 mm, 4 walls, 15 % infill.
- As exported: flat plate down. Ramp faces are 28° off vertical —
  **no supports needed**.
- ~300 g filament, ~7 h on a P1S. Stick Ø14 mm silicone pads into the
  4 foot recesses (slide margin).

## Fit checklist

- [ ] Edge facet rests on the chock's top-rear edge (halves aligned)
- [ ] Back plane touches both ramp faces; screen face unobstructed
- [ ] USB + 3.5 jack clear; cable drops over the side while plugged in
- [ ] Power/volume reachable; rear camera never blocked (flip-safe)
- [ ] Tap test with pads installed

## Two-half assembly (small-bed variant only)

Halves butt at y = 133.2; 3× M3×14–16 + nyloc through the seam holes
(Ø3.4 at x = −30 / 30 / 88, hex pockets Ø6.6 below, csk Ø7 above) + CA
glue. The one-piece variants skip all of this.

## Wall mount (separate, proven print)

nickw444's tape-cleat wall mount is the proven route:
https://makerworld.com/en/models/1693448 (cleat taped to the flat back,
tablet slides up to remove; cleat positioned clear of the rear camera ~26 mm
from a short edge, mid-height). Parametric inset alternative:
https://makerworld.com/en/models/2484339 (Flush Tablet Mount — size to
258.4 × 167.15 × 9.15 + case).

## Battery note (always-on)

6100 mAh Li-poly on the 10 W micro-USB adapter rests at 100 % trickle;
acceptable in ventilated shade; a smart plug cycling the charger daily
is the pragmatic anti-bloat measure.

---
Design lineage: v1 (2026-12-22) chamfer lip + 21 mm-offset pads —
statically broken (tablet rode up the chamfer and spilled forward).
v2.1 — chock + tangent backrest ramps; contact forces script-verified
positive (catch ~4.3 N, ramps ~2.3 N, plate ~0.4 N); re-rendered STLs
verified watertight with ramp faces exactly on the back plane through
B0 = (4.76, 6) (probe: ramp slope 1.8807 in the mesh). OpenSCAD 2021.01.
