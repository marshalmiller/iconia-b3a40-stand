# Desk stand — Acer Iconia One 10 (B3-A40), bare tablet

Custom exact-fit leaning stand. Designed 2026-12-22 from the official
spec sheet (258.4 × 167.15 × 9.15 mm, ~530 g) and the manual "Views"
diagram (verified visually): charging micro-USB + 3.5 mm jack on ONE
short edge; power/volume/mic + covered data-USB/microSD cluster at the
far end of a long edge; rear camera ~26 mm from a short edge at
mid-height; speaker grilles flank the screen on the left/right bezels.

## What it does

- Lean 62° from horizontal, tablet landscape.
- Touches ONLY the two long edges — speaker bezels stay clear.
- Both short ends fully open → **charger stays plugged in while docked**
  (straight micro-USB plug clears everything; cable drops over the side).
- Top corners unobstructed (power/volume reachable).
- Flip-safe: rear camera (y = 25.8 or 240.6 mm) never lands under a wedge;
  works with the USB edge on the left or the right.

## Files

| file | print | notes |
|---|---|---|
| `full_base_slim.stl` | ×1 | **RECOMMENDED for Bambu P1S / A1** — one piece, 135 × 250 mm, fits the 256 mm bed with margin; tablet overhangs the stand ends 4.2 mm/side; NO hardware needed |
| `base_left.stl`  | ×1 | two-piece variant, includes left wedge |
| `base_right.stl` | ×1 | two-piece variant, mirror + right wedge |
| `full_base.stl`  | ×1 | one-piece at 266.4 wide, needs ≥ 270 mm bed |
| `stand.scad`     | — | source; set `bambu_slim=true` for the 250 mm variant |

Sizes: slim one-piece 135 × 250 × 59 mm; halves 135 × 134 × 59 each
(any 220 mm bed). To render variants:
`openscad -D part="full_base" -D bambu_slim=true -o full_base_slim.stl stand.scad`

## Print settings

- Material: PETG recommended (desk stability, low creep); PLA fine indoors.
- 0.2 mm layers, 4 perimeters, 15 % infill (gyroid/grid).
- Orientation: as exported — plate flat on the bed, chamfer face up.
  Wedge slope is 28° from vertical: **no supports needed**.
- Brim on the wedge foot only if your first layer is marginal.

## Assembly

1. Both halves butt at y = 133.2 (lip faces and plate edge align).
2. Clamp; run 3× M3 bolts through the seam line (holes Ø3.4 at
   x = −30 / 30 / 88, nyloc pockets Ø6.6 from below, button-head
   countersinks Ø7 from top). M3×14–16 socket head + nyloc works.
3. One drop of CA glue along both seam faces before bolting = rigid
   (bolts alone are fine for careful use).
4. Stick Ø14 silicone/gripper pads into the 4 recesses
   (slide-resistance: ≈5 N with pads vs 2.6 N bare on wood).
5. Seat the tablet: bottom edge into the chamfered lip, rock back 62°
   onto the wedges. USB edge on either side.

## Check-list before trusting it

- [ ] Speaker bezels (front, both sides of the screen) stay uncovered
- [ ] Charger plugged in: cable drops over the side, presses on no wedge
- [ ] Power/volume cluster (long edge, far end) stays operable
- [ ] Rear camera never blocked by a wedge (check both end-for-end orientations)
- [ ] Tap test: stand does not slide or tip (with pads installed)

## Re-scaling / tweaks (stand.scad)

- Lean angle: `L = 62` (36–75° all work; re-check wedge contact echo).
- More rear stability: `DEPTH` (+10 mm ⇒ tip-back threshold ~+0.3 N).
- Case instead of bare: raise `TT` (and re-check `FIT`, K corner, wpz echo).
- Verify echo line: `Kb=(0.271,10.296) wpz(10)=28.59 wpz(26)=58.68
  zcham(0)=10.83 zcham(8)=6.58` — these four numbers confirm the contact
  geometry is intact after any parameter change.

## Wall-mount alternative (no custom design needed)

The proven universal option (used 3+ years in the author's always-on
Home Assistant dashboard): **"Super Minimal Frameless Tablet/iPad Wall
Mount"** by nickw444 — https://makerworld.com/en/models/1693448 —
tape-on rear cleat + slide-up wall plate; screen frameless, tablet
slides off for handheld use; charging cable routes alongside the cleat.
Place the cleat toward the USB-side long edge, clear of the rear camera
hole (~26 mm from a short edge at mid-height). Also parametric and very
clean: "Flush Tablet Mount (Parametric)" — MakerWorld model 2484339 —
sized to (258.4 + case) × (167.15 + case) × (9.15 + case).

## Charging note (always-on duty)

6100 mAh Li-poly + stock 10 W micro-USB adapter holds the tablet at
100 % (trickle) indefinitely; keep it ventilated and out of direct sun.
Pragmatic battery-bloat mitigation: smart plug cycling the charger
(e.g. 20 h on / 4 h off) — the tablet's own charge controller handles
the rest.

---
Design + verification log: OpenSCAD 2021.01 (EPEL). STLs verified in
python: watertight manifolds, exact bboxes (x −40..95, halves y
0..133.2 / 133.2..266.4, z 0..58.68), volumes 124.3 + 124.3 + 250.2 cm³
(solid ≈ 634 g PETG total; ~15 % infill ⇒ ~300 g printed), void probes
(M3 holes Ø3.4, nyloc pockets, foot recesses) all clear.
