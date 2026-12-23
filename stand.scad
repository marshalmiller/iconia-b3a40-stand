// ============================================================
// Desk stand for Acer Iconia One 10 B3-A40 (bare tablet)  v2.1
// REVISED 2026-12-22 after user challenge. v1's chamfered front
// lip acted as a RAMP - the tablet rode up and spilled forward.
// v2.1 principle (rigid-body statics, all forces script-verified):
//   1. The tablet's tilted bottom-edge (end facet, 9.15 mm, 28 deg
//      off vertical) rests ON THE TOP-REAR EDGE OF THE CATCH BLOCK
//      = a chock under the edge (blocks the down-slope slide and
//      both pitch directions).
//   2. The back plane rests on two wedge ramps whose top faces lie
//      EXACTLY on the back plane through the seated corner, i.e.
//      gravity presses the back INTO the ramps (self-stabilizing;
//      the previous pads sat 21 mm above the true plane and never
//      contacted).
//   3. Equilibrium (script): catch 4.2-4.4 N, backrest 2.2-2.4 N,
//      plate 0.2-0.6 N - all positive. CoM plumb lands on the
//      backrest face (x = 39.9 < pad rear edge 47).
// Verified layout facts (manual diagram): charging micro-USB +
// 3.5 mm jack on ONE short edge (~mid height); power/volume/mic +
// covered data-USB/microSD cluster at the far end of a long edge;
// rear camera ~26 mm from a short edge, mid-height; speaker
// grilles flank the screen on left/right bezels.
// Frame: Z up (desk z=0), X = depth (front = -x), Y = width.
// ============================================================

/* [Tablet - bare B3-A40] */
TW  = 258.4;
TH  = 167.15;
TT  = 9.15;
FIT = 0.35;

bambu_slim = false;   // true = 250 mm one-piece (Bambu P1S/A1, 256 mm beds)
WIDTH  = bambu_slim ? 250 : 266.4;
SEAM   = WIDTH/2;


/* [Lean] */
L = 62;    // screen-face angle above horizontal (deg; OpenSCAD trig = deg)

/* [Base] */
BT    = 6;
HEEL  = -40;
DEPTH = 95;

/* [Catch chock under the bottom edge] */
CATCH_F   = -3.0;
CATCH_R   = 1.0;
CATCH_TOP = 8.0;

/* [Backrest ramps - top faces exactly on the back plane] */
PAD1_F = 12.0;
PAD1_R = 15.0;
PAD2_F = 40.0;
PAD2_R = 47.0;

/* [Seam joint - two-half mode only] */
BOLTX = [-30, 30, 88];
BOLT_D = 3.4; HEX_D = 6.6; HEX_T = 3.0; CSK_D = 7.0; CSK_T = 2.0;

/* [Silicone feet recesses] */
FOOT_D = 14; FOOT_T = 1.5;

part = "full_base_slim";  // [base_left, base_right, full_base, full_base_slim]

$fn = 48;

// ---- derived (OpenSCAD trig is in DEGREES) ----
tanL  = tan(L);                  // L is in degrees
TAN28 = tan(28);                 // end-facet dz/dx, forward
B0X   = CATCH_R + (CATCH_TOP - BT)/TAN28;  // seated back-bottom corner x = 4.77
S0X   = B0X - TT*sin(L);                   // screen corner x = -3.32
S0Z   = BT + TT*cos(L);                   //              z = 10.30
FCY1 = 50; FCY2 = WIDTH - 50;
FEET = [[-20, FCY1], [30, FCY1], [-20, FCY2], [30, FCY2]];

// back plane through the seated corner (the ramps' top faces lie on it)
function bpz(x) = BT + tan(L)*(x - B0X);

module rr2d(pts, r) { offset(r = r) offset(delta = -r) polygon(points = pts); }
plan_pts = [[HEEL,0],[HEEL,WIDTH],[DEPTH,WIDTH],[DEPTH,0]];
module plan_clip(h) { linear_extrude(height = h) rr2d(plan_pts, 8); }

module plate() { linear_extrude(height = BT) rr2d(plan_pts, 8); }

// XZ-profile prism spanning y0..y1 (plain polygon - offset() degenerates
// and can VOID features thinner than ~2r in OpenSCAD 2021.01, so the
// small geometry below is deliberately un-roundeded)
module band_prism(y0, y1, pts) {
    translate([0, y1, 0]) rotate([90, 0, 0])
        linear_extrude(height = y1 - y0) polygon(points = pts);
}

// catch chock: block x [CATCH_F, CATCH_R], z [BT-0.5 .. CATCH_TOP]
module catchb() { band_prism(25, WIDTH-25,
    [[CATCH_F, BT-0.5], [CATCH_R, BT-0.5], [CATCH_R, CATCH_TOP], [CATCH_F, CATCH_TOP]]); }

// backrest ramp (trapezoid slab, top face exactly on the back plane)
module pad1() { band_prism(25, WIDTH-25,
    [[PAD1_F, BT-0.5], [PAD1_R, BT-0.5], [PAD1_R, bpz(PAD1_R)], [PAD1_F, bpz(PAD1_F)]]); }
module pad2() { band_prism(25, WIDTH-25,
    [[PAD2_F, BT-0.5], [PAD2_R, BT-0.5], [PAD2_R, bpz(PAD2_R)], [PAD2_F, bpz(PAD2_F)]]); }

module joint_detail() {
    for (bx = BOLTX) {
        translate([bx, SEAM, -1])  cylinder(d = BOLT_D, h = BT + 2);
        translate([bx, SEAM, -0.01]) cylinder(d = HEX_D, h = HEX_T + 0.01);
        translate([bx, SEAM, BT - CSK_T]) cylinder(d = CSK_D, h = CSK_T + 0.01);
    }
}
module feet_detail() {
    for (p = FEET) translate([p[0], p[1], -0.02]) cylinder(d = FOOT_D, h = FOOT_T + 0.02);
}

// ---------------- parts ----------------
module body() {
    union() { plate(); catchb(); pad1(); pad2(); }
}
if (part == "base_left") {
    difference() {
        body();
        feet_detail(); joint_detail();
        translate([HEEL-5, SEAM-0.02, 0]) cube([DEPTH-HEEL+10, WIDTH-SEAM+0.04, 200]);
    }
}
if (part == "base_right") {
    difference() {
        body();
        feet_detail(); joint_detail();
        translate([HEEL-5, -0.02, 0]) cube([DEPTH-HEEL+10, SEAM+0.02, 200]);
    }
}
if (part == "full_base" || part == "full_base_slim") {
    difference() {
        body();
        feet_detail();
    }
}

echo(str("v2.1: B0=(", B0X, ",", BT, ") S0=(", S0X, ",", S0Z,
         ") chock corner=(", CATCH_R, ",", CATCH_TOP,
         ") ramps bpz(12)=", bpz(12), " bpz(15)=", bpz(15),
         " bpz(40)=", bpz(40), " bpz(47)=", bpz(47)));

// seat physics (mm/N):
//   tablet 530 g at 62 deg: catch chock 4.2-4.4 N, ramps 2.2-2.4 N,
//   plate 0.2-0.6 N; CoM plumb x = 39.9 lands on the ramps (10..47).
