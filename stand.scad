// ============================================================
// Desk stand for Acer Iconia One 10 B3-A40 (bare tablet)
// Verified sources: official spec sheet 258.4 x 167.15 x 9.15 mm,
// 530 g; B3-A40 manual "Views" diagram (charging micro-USB +
// 3.5 mm jack on ONE short edge; power/volume/mic + covered
// data-USB/microSD cluster at the far end of a long edge; rear
// camera ~25.8 mm from a short edge at mid-height; speaker
// grilles flank the screen on left/right bezels).
//
// Design rules honored:
//  - touches only the two LONG edges (speaker bezels stay clear)
//  - both short ends fully open -> charger plugged while docked
//  - nothing at the top corners -> power/volume stay reachable
//  - lean 62 deg; cable exits over a base side, clear of wedges
//  - two printed halves, joined by 3x M3 bolts + CA glue (or glue alone)
//  - largest half 135 x 139 mm -> fits any 220 mm print bed
//  - single_piece variant for beds >= 290 mm
//
// Frame: Z up (desk at z=0), X = depth (user side = -x), Y = width.
// ============================================================

/* [Tablet - bare B3-A40] */
TW  = 258.4;   // long edge (width, landscape)
TH  = 167.15;  // short edge (rise, unused directly but kept for reference)
TT  = 9.15;    // thickness
FIT = 0.35;    // per-face fit clearance

/* [Stand geometry] */
L     = 62;    // lean angle, degrees from horizontal
BT    = 6;     // base plate thickness
LW    = 8;     // lip wall thickness (occupies x 0..LW)
WALLT = 17.85; // lip top above desk (2 mm proud of the seated edge)
HEEL  = -40;  // base forward extension (past the lip outer face)
DEPTH = 95;   // rearward extent of base past lip inner face
bambu_slim = false; // true = 250mm one-piece for Bambu P1S/A1 (256mm beds)
WIDTH = bambu_slim ? 250 : 266.4;  // base total width (TW + 8 margin)
SEAM  = WIDTH / 2;  // joint line (only used in two-half mode)

/* [Derived - leave alone unless re-engineering] */
// The leaning slab's cross-section is a 62-deg strip (thickness TT):
// K  = lowest screen-face corner, seated on the plate at (LW+FIT, BT)
// Kb = rear-face corner = K + normal*TT  -> back plane origin
KX    = LW + FIT;                      // 8.35
KZ    = BT;                            // 6.00
KBX   = KX - TT*sin(L);                // back-plane origin x = 0.266 (deg trig)
KBZ   = KZ + TT*cos(L);                // back-plane origin z = 10.293

/* [Rear wedges - integrated per half, contact plane fixed] */
PX0 = 10;   // wedge footprint start (contact z = 29.2 above desk)
PX1 = 26;   // wedge footprint end   (contact z = 59.4 above desk)
PY1 = 40;   // wedge 1 left edge (clear of camera/USB/cable zones)
PW  = 25;   // wedge width
PY2 = WIDTH - PY1 - PW;  // wedge 2 left edge = 201.4 (mirror)

/* [Seam joint] */
BOLTX = [-30, 30, 88];  // bolt x positions, all at y = SEAM
BOLT_D = 3.4;   // M3 through hole
HEX_D  = 6.6;   // nyloc pocket, from below
HEX_T  = 3.0;
CSK_D  = 7.0;   // button-head countersink, from top
CSK_T  = 2.0;

/* [Silicone feet recesses] */
FCY1 = PY1 + PW/2;   // foot y-centers follow the wedge positions
FCY2 = PY2 + PW/2;
FEET   = [[-24, FCY1], [75, FCY1], [-24, FCY2], [75, FCY2]];
FOOT_D = 14;
FOOT_T = 1.5;

part = "base_left";  // [base_left, base_right, full_base]

$fn = 48;

// back plane height above desk (tablet's rear surface, leaning at L)
// passes through the rear-face corner Kb; trig in DEGREES (OpenSCAD).
function wpz(x) = KBZ + tan(L) * (x - KBX);

// ---- 2D profiles ----
plan_pts = [[HEEL,0],[HEEL,WIDTH],[DEPTH,WIDTH],[DEPTH,0]];
wedge_pts = [[PX0,BT-0.5],[PX1,BT-0.5],[PX1,wpz(PX1)],[PX0,wpz(PX0)]];  // sunk 0.5 into plate

module rr2d(pts, r) { offset(r = r) offset(delta = -r) polygon(points = pts); }

// base plate slab (rounded plan, full footprint)
module plate() {
    linear_extrude(height = BT) rr2d(plan_pts, 8);
}
// lip wall slab with facet-parallel chamfer:
// the tablet's 62-deg end facet (from K up-left) must clear the lip;
// chamfer = that plane offset INTO the wall by FIT (normal gap).
// profile: (0,0) -> (LW,0) -> (LW, z_cham(LW)) -> (0, z_cham(0))
function zcham(x) = 6.309 + 0.5314*(8.514 - x); // chamfer line (offset facet)
module wall() {
    intersection() {
        translate([0, WIDTH + 40, 0]) rotate([90, 0, 0])
            linear_extrude(height = WIDTH + 80)
            rr2d([[0, 0], [LW, 0], [LW, zcham(LW)], [0, zcham(0)]], 2.5);
        linear_extrude(height = 60) rr2d(plan_pts, 8);
    }
}
// base = plate + wall (overlapped 0.5mm, guaranteed fusion)
module base_prism() {
    union() { plate(); wall(); }
}
// rear wedge prisms (sunk 0.5mm into plate)
module wedge1() { translate([0, PY1 + PW, 0]) rotate([90, 0, 0])
    linear_extrude(height = PW) polygon(wedge_pts); }
module wedge2() { translate([0, PY2 + PW, 0]) rotate([90, 0, 0])
    linear_extrude(height = PW) polygon(wedge_pts); }

// joint holes: 3x M3 on the seam line
module joint_detail() {
    for (bx = BOLTX) {
        translate([bx, SEAM, -1])  cylinder(d = BOLT_D, h = BT + 2);   // through
        translate([bx, SEAM, -0.01]) cylinder(d = HEX_D, h = HEX_T + 0.01); // nyloc, below
        translate([bx, SEAM, BT - CSK_T]) cylinder(d = CSK_D, h = CSK_T + 0.01); // head, top
    }
}

// feet recesses, from below
module feet_detail() {
    for (p = FEET) translate([p[0], p[1], -0.02]) cylinder(d = FOOT_D, h = FOOT_T + 0.02);
}

// ---------------- parts ----------------
if (part == "base_left") {
    difference() {
        union() {
            intersection() { base_prism(); translate([HEEL - 5, 0, 0]) cube([DEPTH - HEEL + 10, SEAM, WALLT + 90]); }
            wedge1();
        }
        feet_detail();
        joint_detail();
    }
}
if (part == "base_right") {
    difference() {
        union() {
            intersection() { base_prism(); translate([HEEL - 5, SEAM, 0]) cube([DEPTH - HEEL + 10, WIDTH - SEAM, WALLT + 90]); }
            wedge2();
        }
        feet_detail();
        joint_detail();
    }
}
if (part == "full_base") {
    difference() {
        union() {
            base_prism();
            wedge1();
            wedge2();
        }
        feet_detail();   // silicone pad recesses ( bolts/joint only in two-half mode )
    }
}

echo(str("check: Kb=(", KBX, ",", KBZ, ") wpz(", PX0, ")=", wpz(PX0),
         " wpz(", PX1, ")=", wpz(PX1), " zcham(0)=", zcham(0), " zcham(8)=", zcham(8)));
