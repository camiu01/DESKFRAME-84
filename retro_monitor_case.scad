// ==============================================================================
// DESKFRAME-84 - Retro desk all-in-one for Arzopa 15.6" + Firebat F1P
// @file retro_monitor_case.scad
// Customizer variables, geometry and print-oriented part selector.
// Bodies use TABS for indentation.
// SPDX-License-Identifier: CC-BY-SA-4.0
// Copyright (c) 2026 Camiu (https://github.com/camiu01)
// Licensed under CC BY-SA 4.0. See LICENSE or https://creativecommons.org/licenses/by-sa/4.0/
// ==============================================================================
//
// Frame of reference (assembly, monitor upright):
//   X = width  (0 .. 355 = monitor left .. right, seen from the front)
//   Y = depth  (0 = monitor glass, +Y toward the back)
//   Z = height (0 = monitor bottom edge)
// Every printable part comes out already oriented for the bed, no supports.

/* [Part Selection] */

// Part to render: assembly preview, a bed-oriented print part, the logo inlay or a quick test part
part = "assembly"; // [assembly, bezel_q0, bezel_q1, bezel_q2, bezel_q3, cover_q0, cover_q1, cover_q2, cover_q3, plate, hump, stand, channel, logo_inlay, test_bezel, test_coupon]

/* [Render & Tolerances] */

// Clearance offset applied to all fits and pockets for FDM printer tolerances (mm)
tol = 0.3; // [0.1:0.05:0.6]

// Shell wall thickness (mm)
w = 2.4; // [1.6:0.4:4.0]

// Heat-set insert hole diameter, M3x6x5 (mm)
ins_d = 4.6; // [4.0:0.1:5.0]

// Heat-set insert hole depth (mm)
ins_h = 6.5; // [4.0:0.5:8.0]

// M3 clearance hole diameter (mm)
m3 = 3.4; // [3.2:0.1:3.8]

// M3 countersunk head diameter (mm)
m3_head = 6.2; // [5.5:0.1:7.0]

/* [Monitor - Arzopa 15.6] */

// Panel width (mm)
mon_w = 355.0; // [300.0:0.5:400.0]

// Panel height (mm)
mon_h = 220.0; // [180.0:0.5:260.0]

// Thin upper band thickness (mm)
mon_t_top = 4.7; // [3.0:0.1:8.0]

// Lower electronics band thickness (mm)
mon_t_bot = 10.3; // [6.0:0.1:15.0]

// Electronics band height from the bottom edge (mm)
mon_step_h = 71.2; // [40.0:0.1:100.0]

// Bezel overlap on the black border, left side (mm)
view_l = 6.0; // [0.0:0.5:15.0]

// Bezel overlap on the black border, right side (mm)
view_r = 6.0; // [0.0:0.5:15.0]

// Bezel overlap on the black border, top (mm)
view_t = 6.0; // [0.0:0.5:15.0]

// Bezel overlap on the black border, bottom (mm)
view_b = 10.0; // [0.0:0.5:20.0]

// Left port zone start, from the bottom edge (mm)
port_z0 = 12.0; // [0.0:1.0:70.0]

// Left port zone end, from the bottom edge (mm)
port_z1 = 66.0; // [20.0:1.0:71.0]

// Right controls + AUX cutout start, from the bottom edge (mm)
ctrl_z0 = 10.0; // [0.0:1.0:70.0]

// Right controls + AUX cutout end, from the bottom edge (mm)
ctrl_z1 = 62.0; // [20.0:1.0:71.0]

// Right controls cutout width, finger access to OSD buttons (mm)
ctrl_d = 11.0; // [6.0:0.5:12.0]

// Right controls outer funnel width at the side face, fingertip entry (mm)
ctrl_flare = 14.0; // [8.0:0.5:20.0]

/* [Bezel] */

// Side border width (mm)
b_side = 12.0; // [10.0:1.0:20.0]

// Top border width (mm)
b_top = 12.0; // [8.0:1.0:20.0]

// Lower louvered band height (mm)
b_bot = 38.0; // [25.0:1.0:60.0]

// Front plate thickness (mm)
ft = 5.0; // [3.0:0.5:8.0]

// Inward window chamfer, keep <= front plate thickness (mm)
chamfer = 4.0; // [0.0:0.5:8.0]

// Louver slot height (mm)
louver_h = 2.5; // [1.5:0.5:5.0]

// Louver slot pitch (mm)
louver_pitch = 5.5; // [4.0:0.5:10.0]

// Louver side margin (mm)
louver_x0 = 20.0; // [5.0:1.0:80.0]

/* [Logo Badge] */

// Badge text engraved in the louvered band
badge_text = "DESKFRAME-84";

// Badge text height (mm)
badge_size = 7.0; // [4.0:0.5:12.0]

// Badge left margin (mm)
badge_x0 = 20.0; // [5.0:1.0:60.0]

// Badge inlay depth, 3 layers at 0.2 mm (mm)
badge_depth = 0.6; // [0.4:0.2:1.2]

// Show the logo mark (assets/logo_mark.svg) left of the badge text
logo_mark = true;

// Logo mark height (mm)
logo_mark_h = 16.0; // [8.0:0.5:17.0]

/* [Rubber Feet] */

// Adhesive rubber foot diameter (mm)
foot_d = 10.0; // [6.0:0.5:15.0]

// Foot recess depth, keep below foot thickness (mm)
foot_depth = 1.2; // [0.6:0.2:2.0]

// Kickstand foot pad length along the desk (mm)
stand_pad = 14.0; // [8.0:1.0:20.0]

/* [Carry Handle] */

// Handle post height above the hump (mm)
handle_h = 30.0; // [20.0:1.0:45.0]

// Handle depth from the hump back (mm)
handle_d = 12.0; // [8.0:1.0:20.0]

// Handle span between post centres (mm)
handle_span = 90.0; // [60.0:5.0:120.0]

/* [Print Aids] */

// Add anti-lift discs (mouse ears) to the bezel quarter corners
ears = true;

// Anti-lift disc diameter (mm)
ear_d = 20.0; // [10.0:1.0:30.0]

// Anti-lift disc thickness, 2 layers at 0.2 mm (mm)
ear_h = 0.4; // [0.2:0.2:1.0]

/* [Tilt & Kickstand] */

// Backward lean, 20 = screen at 70 degrees (deg)
tilt = 20; // [10:1:30]

// Kickstand angle to the desk (deg)
stand_angle = 55; // [40:1:75]

// Kickstand width (mm)
stand_w = 100.0; // [60.0:5.0:120.0]

// Kickstand plate thickness (mm)
stand_t = 3.2; // [2.0:0.2:5.0]

// Hinge knuckle radius (mm)
knuckle_r = 5.0; // [4.0:0.5:7.0]

// Outer hinge knuckle width (mm)
knuckle_w = 10.0; // [6.0:1.0:15.0]

/* [Rear Cover] */

// Cover skin thickness (mm)
cov_t = 2.0; // [1.6:0.2:3.0]

// Riser thickness resting on the 71.2 mm monitor step (mm)
riser_t = 4.0; // [2.0:0.5:8.0]

// Upper-zone waffle rib pitch (mm)
waffle_p = 15.0; // [10.0:1.0:25.0]

// Upper-zone waffle rib thickness (mm)
waffle_t = 1.6; // [1.2:0.2:3.0]

/* [Mini PC - Firebat F1P] */

// PC body width and depth (mm)
pc = 128.0; // [100.0:0.5:160.0]

// PC body height (mm)
pc_h = 47.0; // [30.0:0.5:70.0]

// Air gap between mounting plate and PC base (mm)
pc_gap = 8.0; // [4.0:1.0:15.0]

// Side threaded hole height from the PC base (mm)
pc_side_h = 34.0; // [10.0:0.5:45.0]

// Side threaded hole X offset from the hump centre (mm)
pc_side_x = 0.0; // [-50.0:0.5:50.0]

// VESA hole pattern (mm)
vesa = 75; // [50, 75, 100]

// VESA screw clearance, 3.4 = M3, 4.5 = M4 (mm)
vesa_d = 3.4; // [3.4, 4.5]

// Mounting plate thickness, fits M3x6x5 inserts (mm)
plate_t = 6.5; // [5.0:0.5:10.0]

// Mounting plate flange beyond the hump (mm)
plate_f = 10.0; // [6.0:1.0:20.0]

// Hump bottom height (mm)
hump_z0 = 30.0; // [10.0:1.0:80.0]

// Left I/O window end, from the PC base; open down to the plate so it needs no bridge (mm)
io_y1 = 31.0; // [10.0:0.5:47.0]

// Left I/O window start, from the PC bottom edge (mm)
io_z0 = 4.0; // [0.0:1.0:60.0]

// Left I/O window end, from the PC bottom edge (mm)
io_z1 = 124.0; // [40.0:1.0:128.0]

// Cable channel height (mm)
cable_z = 45.0; // [20.0:1.0:65.0]

// Right rear-panel window end (DC, HDMI, DP, LAN, 4x USB-A, exhaust vents), from the PC base; open down to the plate (mm)
rw_y1 = 44.0; // [10.0:0.5:47.0]

// Right rear-panel window top, above the PC bottom edge (mm)
rw_z1 = 124.0; // [10.0:1.0:128.0]

// Downward cable notch length in the hump floor, right end (mm)
rw_len = 22.0; // [10.0:1.0:60.0]

/* [Part Splitting] */

// Bezel horizontal split line (mm)
split_z = 110.0; // [80.0:1.0:140.0]

// Cover vertical split line, offset from the bezel seam (mm)
csplit_x = 200.0; // [160.0:1.0:210.0]

// Cover horizontal split line, offset from the bezel seam (mm)
csplit_z = 140.0; // [100.0:1.0:180.0]

/* [Hidden] */

// Channel tongue length under the plate (mm)
ch_tongue = 10;
// Channel screw boss Z, above the cable slot (mm)
ch_boss_z = 71;
// Assembly-guide step, 99 = everything
asm_step = 99;
$fn = 40;
louver_x1 = mon_w - louver_x0;
// Badge length estimate (bold sans caps, ~0.88 em per glyph) and louver start after it
mark_w = logo_mark ? logo_mark_h * 60 / 54.6 + 4 : 0;   // mark width + gap before the text
badge_len = mark_w + len(badge_text) * badge_size * 0.88;
louver_start = badge_x0 + badge_len + 10;
split_x = mon_w / 2;

// ==============================================================================
// DERIVED
// ==============================================================================
X0 = -b_side;  X1 = mon_w + b_side;
Z0 = -b_bot;   Z1 = mon_h + b_top;
ci_low = mon_t_bot + tol;         // cover inner face, lower zone
ci_up  = mon_t_top + tol;         // cover inner face, upper zone
rim    = ci_low + cov_t;          // flat back plane of the frame
step_z = mon_step_h + tol;
riser_top = step_z + riser_t;
w_bot  = (ft + rim) * tan(tilt) + w;   // bottom wall survives the foot cut

CX0 = X0 + w + tol;  CX1 = X1 - w - tol;
CZ0 = Z0 + w_bot + tol;  CZ1 = Z1 - w - tol;

hcx   = mon_w/2;                  // hump centre X
hw    = pc + 2*tol + 2*w;
hx0   = hcx - hw/2;  hx1 = hcx + hw/2;
hz0   = hump_z0;     hz1 = hz0 + hw;
hy0   = rim + plate_t;            // hump rim / plate back face
y_pc  = hy0 + pc_gap;             // PC base plane
hy1   = y_pc + pc_h + tol + w;    // hump back face
pcx0  = hx0 + w + tol;  pcz0 = hz0 + w + tol;

px0 = hx0 - plate_f; px1 = hx1 + plate_f;
pz0 = hz0 - plate_f; pz1 = hz1 + plate_f;

// kickstand
kpy = hy1 - knuckle_r;  kpz = hz0 - knuckle_r;   // pivot
k_hdesk = -(kpy + ft)*sin(tilt) + (kpz - Z0)*cos(tilt);
stand_len = k_hdesk / sin(stand_angle) + 2;
stand_gamma = 90 + stand_angle - tilt;

ch_boss_x = (CX0 - tol)/2;  // centre of the left cavity
dc_tie_x = hx1 - w - rw_len - 8;   // zip-tie anchor X, just left of the DC window
band_mid = (Z0 + w_bot - 12) / 2;   // badge Z, centre of the louvered band
function foot_feet_t() = ((ft + rim) / cos(tilt)) / 2;   // foot recess centre along the foot plane
function ci(z) = z < riser_top ? ci_low : ci_up;

pillars = concat(
	[for (z=[-20, 95, 125, 170, 205]) [(X0+w-tol)/2, z]],
	[for (z=[-20, 95, 125, 170, 205]) [(mon_w+tol+X1-w)/2, z]],
	[for (x=[25, 100, 165, 190, 255, 330]) [x, (mon_h+tol+Z1-w)/2]],
	[for (x=[25, 100, 165, 190, 255, 330]) [x, -7.5]]
);
plate_screws = [[px0+5,pz0+5],[px1-5,pz0+5],[px0+5,pz1-5],[px1-5,pz1-5]];
hump_tabs = [ // [x, z, dir]  dir: outward normal in XZ
	[hcx, hz0, [0,-1]], [hcx, hz1, [0,1]] ];   // side walls are open down to the plate
function tab_pos(t) = [t[0] + t[2][0]*(4.5), t[1] + t[2][1]*(4.5)];

echo(str("Stand length=", stand_len, "  open angle=", stand_gamma,
				 "  hump depth=", hy1, "  total depth=", hy1+ft));

// ==============================================================================
// HELPERS
// ==============================================================================
module ycyl(d, y0, y1) translate([0, y0, 0]) rotate([-90,0,0]) cylinder(d=d, h=y1-y0);
module box(p0, p1) translate(p0) cube(p1 - p0);
module csink_y(y, dir) // countersink cone opening toward dir (+1/-1) at plane y
	translate([0, y, 0]) rotate([dir>0 ? -90 : 90, 0, 0]) translate([0,0,-(m3_head-m3)/2-0.01])
		cylinder(d1=m3, d2=m3_head, h=(m3_head-m3)/2+0.02);

module quarter(i, j, sx, sz)
	intersection() {
		children();
		translate([i==0 ? sx-1000 : sx, -500, j==0 ? sz-1000 : sz]) cube(1000);
	}

// ==============================================================================
// BEZEL (FRONT FRAME)
// ==============================================================================
module bezel() {
	difference() {
		union() {
			difference() {
				box([X0, -ft, Z0], [X1, rim, Z1]);
				box([X0+w, 0, Z0+w_bot], [X1-w, rim+1, Z1-w]);         // interior
			}
			// monitor shelf (weight onto lower band)
			box([0, 0, -tol-3], [mon_w, ci_low, -tol]);
			// pillars for cover screws
			for (p = pillars) translate([p[0], 0, p[1]]) ycyl(8, -0.01, ci(p[1]));
			// lateral locating ribs (keep away from port/control zones)
			for (z = [80, 150, 190]) {
				box([X0+w-0.01, 0, z], [-tol, ci_up, z+8]);
				box([mon_w+tol, 0, z], [X1-w+0.01, ci_up, z+8]);
			}
			for (x = [60, 140, 215, 295]) box([x, 0, mon_h+tol], [x+8, ci_up, Z1-w+0.01]);
		}
		// chamfered window (bevel inward)
		hull() {
			box([view_l-chamfer, -ft-0.01, view_b-chamfer], [mon_w-view_r+chamfer, -ft+0.01, mon_h-view_t+chamfer]);
			box([view_l, -0.01, view_b], [mon_w-view_r, 0.5, mon_h-view_t]);
		}
		// 80s horizontal louvers
		for (z = [Z0+w_bot+1 : louver_pitch : -12-louver_h])
			hull() for (x = [louver_start, louver_x1]) translate([x, 0, z+louver_h/2])
				rotate([90,0,0]) translate([0,0,-1]) cylinder(d=louver_h, h=ft+2, $fn=16);
		// logo badge pocket (filled by logo_inlay, colour-swapped in the slicer)
		translate([0, -ft-0.01, 0]) logo_2d_extrude(badge_depth+0.01);
		// adhesive rubber feet recesses in the tilted foot
		for (x = [40, mon_w-40]) translate([x, -ft, Z0]) rotate([tilt,0,0])
			translate([0, foot_feet_t(), -0.01]) cylinder(d=foot_d+tol, h=foot_depth+0.01);
		// right side: one rounded cutout for AUX + OSD/power buttons
		hull() for (z = [ctrl_z0+ctrl_d/2, ctrl_z1-ctrl_d/2]) translate([mon_w+tol-1, ci_low/2, z])
			rotate([0,90,0]) cylinder(d=ctrl_d, h=X1-mon_w+2);
		// funnel from the monitor edge to the outer face so a fingertip reaches the buttons
		hull() for (z = [ctrl_z0+ctrl_d/2, ctrl_z1-ctrl_d/2]) translate([mon_w+tol+1, ci_low/2, z])
			rotate([0,90,0]) cylinder(d1=ctrl_d, d2=ctrl_flare, h=X1-mon_w-tol-0.99);
		// insert holes in pillars
		for (p = pillars) translate([p[0], 0, p[1]]) {
			ycyl(ins_d, ci(p[1])-ins_h, ci(p[1])+0.1);
		}
		// flat foot: bottom plane parallel to desk at `tilt`
		translate([X0-1, -ft, Z0]) rotate([tilt,0,0]) translate([0,-100,-100]) cube([X1-X0+2, 300, 100]);
	}
}

// ==============================================================================
// REAR COVER (STEPPED: HUGS 4.7 / 10.3 PROFILE, RESTS ON THE STEP)
// ==============================================================================
module cover() {
	difference() {
		union() {
			box([CX0, ci_low, CZ0], [CX1, rim, riser_top]);                 // lower slab
			box([CX0, ci_up, step_z], [CX1, rim, riser_top]);               // riser = load bearing on step
			box([CX0, ci_up, riser_top], [CX1, ci_up+cov_t, CZ1]);          // upper slab
			// waffle ribs -> flat back plane, prints without support
			intersection() {
				box([CX0, ci_up, riser_top], [CX1, rim, CZ1]);
				union() {
					for (x = [CX0 : waffle_p : CX1]) box([x, ci_up, riser_top], [x+waffle_t, rim, CZ1]);
					for (z = [riser_top : waffle_p : CZ1]) box([CX0, ci_up, z], [CX1, rim, z+waffle_t]);
					box([CX0, ci_up, riser_top], [CX1, rim, riser_top+2]);
					box([CX0, ci_up, CZ1-2], [CX1, rim, CZ1]);
					box([CX0, ci_up, riser_top], [CX0+2, rim, CZ1]);
					box([CX1-2, ci_up, riser_top], [CX1, rim, CZ1]);
				}
			}
			// channel screw boss (inner side, inside the empty left cavity)
			translate([ch_boss_x, 0, ch_boss_z]) ycyl(8, ci_low-ins_h-0.5, ci_low+0.01);
			// solid bosses where screws cross the waffle
			for (p = concat(pillars, plate_screws)) if (p[1] >= riser_top)
				translate([p[0], 0, p[1]]) ycyl(8, ci_up, rim);
		}
		// screws into bezel pillars (countersunk on the back)
		for (p = pillars) translate([p[0], 0, p[1]]) {
			ycyl(m3, ci(p[1])-1, rim+1);
			csink_y(rim, 1);
		}
		// plate screws (from inside, countersunk toward the monitor)
		for (p = plate_screws) translate([p[0], 0, p[1]]) {
			ycyl(m3, ci(p[1])-1, rim+1);
			csink_y(ci(p[1]), -1);
		}
		translate([ch_boss_x, 0, ch_boss_z]) { ycyl(ins_d, ci_low-ins_h-1, ci_low-0.6); ycyl(m3, ci_low-1, rim+1); }
		// cable exit of the 90° USB-C plug
		box([CX0-1, ci_low-1, port_z0], [-tol-0.5, rim+1, port_z1]);
	}
}

// ==============================================================================
// MOUNTING PLATE (VESA STANDOFFS, OPEN FOR AIRFLOW)
// ==============================================================================
module plate() {
	difference() {
		union() {
			box([px0, rim, pz0], [px1, hy0, pz1]);
			for (sx=[-1,1], sz=[-1,1]) translate([hcx+sx*vesa/2, 0, pcz0+pc/2+sz*vesa/2])
				ycyl(10, hy0-0.01, y_pc);
		}
		// air slots (skip VESA rows)
		for (z = [pcz0+8 : 7 : pcz0+pc-8])
			if (abs(z-(pcz0+pc/2+vesa/2)) > 8 && abs(z-(pcz0+pc/2-vesa/2)) > 8)
				hull() for (x=[hx0+12, hx1-12]) translate([x, 0, z]) ycyl(3.5, rim-1, hy0+1);
		for (sx=[-1,1], sz=[-1,1]) translate([hcx+sx*vesa/2, 0, pcz0+pc/2+sz*vesa/2])
			{ ycyl(vesa_d, rim-1, y_pc+1); csink_y(rim, -1); }
		for (p = plate_screws) translate([p[0],0,p[1]]) ycyl(ins_d, hy0-ins_h, hy0+0.1);
		for (t = hump_tabs) let(q = tab_pos(t)) translate([q[0],0,q[1]]) ycyl(ins_d, hy0-ins_h, hy0+0.1);
		box([px0-1, rim-1, cable_z-8.6-tol], [px0+ch_tongue+tol, rim+1.2+tol, cable_z+7.6+tol]);   // channel tongue pocket
	}
}

// ==============================================================================
// HUMP SHELL
// ==============================================================================
module hump() {
	difference() {
		union() {
			difference() {
				box([hx0, hy0, hz0], [hx1, hy1, hz1]);
				box([hx0+w, hy0-1, hz0+w], [hx1-w, hy1-w, hz1-w]);
			}
			// rim tabs with 45° gussets (supportless, back-down print)
			for (t = hump_tabs) let(q = tab_pos(t), d = t[2])
				hull() {
					translate([q[0], 0, q[1]]) ycyl(9, hy0, hy0+4);
					translate([t[0]-d[0]*w/2, 0, t[1]-d[1]*w/2])
						box([-4.5*abs(d[1])-0.5, 0, -4.5*abs(d[0])-0.5], [4.5*abs(d[1])+0.5, hy0+13, 4.5*abs(d[0])+0.5]);
				}
			// DC cable zip-tie anchor under the DC window (45° gusset toward the bed)
			hull() {
				box([dc_tie_x-5, y_pc+12, hz0-6], [dc_tie_x+5, y_pc+24, hz0+0.01]);
				box([dc_tie_x-5, y_pc+12, hz0-0.01], [dc_tie_x+5, y_pc+30, hz0+0.01]);
			}
			// carry handle: arch profile extruded along Y, prints with zero overhang
			translate([0, hy1-handle_d, 0]) difference() {
				box([hcx-handle_span/2-4, 0, hz1-0.01], [hcx+handle_span/2+4, handle_d, hz1+handle_h]);
				box([hcx-handle_span/2+4, -1, hz1-1], [hcx+handle_span/2-4, handle_d+1, hz1+handle_h-7]);
			}
			// hinge knuckles (outer)
			for (s=[-1,1]) translate([hcx + s*(stand_w/2 + 0.5 + knuckle_w/2) - knuckle_w/2, 0, 0])
				hull() {
					translate([0, kpy, kpz]) rotate([0,90,0]) cylinder(r=knuckle_r, h=knuckle_w);
					box([0, kpy-knuckle_r, hz0-0.01], [knuckle_w, hy1, hz0+w]);
					box([0, kpy, kpz-knuckle_r], [knuckle_w, hy1, hz0]);
				}
		}
		// I/O window (left): USB4, 2x USB-A, headphone, power button
		box([hx0-1, hy0-1, pcz0+io_z0], [hx0+w+1, y_pc+io_y1, pcz0+io_z1]);
		// rear panel window (right): DC, HDMI, DP, LAN, USB-A and the exhaust vents, plus a downward cable notch
		box([hx1-w-rw_len, hy0-1, hz0-1], [hx1+1, y_pc+rw_y1, pcz0+rw_z1]);
		// side screws into the PC's threaded holes (top & bottom walls)
		for (s = [-1,1]) translate([hcx+pc_side_x, y_pc+pc_side_h, s>0 ? hz1 : hz0]) {
			translate([0,0,-w-1]) cylinder(d=m3, h=2*w+2);
			mirror([0,0,s>0?0:1]) translate([0,0,-(m3_head-m3)/2]) cylinder(d1=m3, d2=m3_head, h=(m3_head-m3)/2+0.01);
		}
		// rear horizontal louvers above the stand zone
		for (z = [kpz+stand_len+6 : 6 : hz1-10])
			hull() for (x=[hx0+12, hx1-12]) translate([x, hy1-w-1, z]) rotate([-90,0,0]) cylinder(d=3, h=w+2, $fn=16);
		// zip-tie tunnel (2.5 mm ties)
		box([dc_tie_x-1.75, y_pc+10, hz0-4.5], [dc_tie_x+1.75, y_pc+32, hz0-2.5]);
		// driver access to the top side screw through the handle bar
		translate([hcx+pc_side_x, y_pc+pc_side_h, hz1+handle_h-8]) cylinder(d=7, h=10);
		// tab holes
		for (t = hump_tabs) let(q = tab_pos(t)) translate([q[0],0,q[1]])
			{ ycyl(m3, hy0-1, hy0+20); csink_y(hy0+4, 1); }
		// hinge: one M3 countersunk screw per side, into inserts in the stand knuckle
		translate([hx0-1, kpy, kpz]) rotate([0,90,0]) cylinder(d=m3, h=hw+2);
		for (s=[-1,1]) translate([hcx + s*(stand_w/2 + 0.5 + knuckle_w), kpy, kpz])
			rotate([0, s>0 ? 90 : -90, 0]) translate([0,0,-(m3_head-m3)/2]) cylinder(d1=m3, d2=m3_head, h=(m3_head-m3)/2+0.01);
	}
}

// ==============================================================================
// KICKSTAND (LOCAL FRAME: PIVOT AT ORIGIN, CLOSED = ALONG +Z)
// ==============================================================================
module stand_placed(open=true)
	translate([hcx, kpy, kpz]) rotate([open ? -stand_gamma : 0, 0, 0])
		stand_local();
module stand_local() // profile in (Z,Y) extruded along X, centred
	difference() {
		translate([-stand_w/2,0,0]) rotate([90,0,90]) linear_extrude(stand_w) profile_zy();
		for (s=[-1,1]) translate([s*(stand_w/2+0.01), 0, 0]) rotate([0, s>0 ? -90 : 90, 0]) cylinder(d=ins_d, h=ins_h);
	}
module profile_zy() // 2D: x-axis = local Y, y-axis = local Z
	difference() {
		union() {
			hull() { circle(r=knuckle_r); translate([knuckle_r, 0]) square([stand_t, 1]); }
			translate([knuckle_r, 0]) square([stand_t, stand_len]);
			// foot pad: flat face parallel to the desk when open, for an adhesive rubber strip/foot
			hull() {
				translate([knuckle_r, stand_len-1]) square([stand_t, 1]);
				translate([knuckle_r+stand_t, stand_len]) rotate(tilt+stand_gamma) translate([-stand_pad/2, 0]) square([stand_pad, 1.5]);
			}
			// stop tab: lies under hump bottom when opened
			rotate(stand_gamma) translate([-16, knuckle_r-3]) square([16, 3]);
		}
		circle(d=m3);
	}

// ==============================================================================
// OUTPUT
// ==============================================================================
beige = "#d9cdb2"; grey = "#8c8f91";

// separate U channel (left cavity -> hump I/O side), glued to the cover back
// U channel (left cavity -> hump I/O side). No glue:
//   right end = tongue slid into a pocket under the plate,
//   left end  = tab screwed (M3x12 countersunk) into an insert boss on the cover.
module channel()
	difference() {
		union() {
			box([CX0+0.3, rim, cable_z-8.6], [px0-0.3, rim+6, cable_z+7.6]);
			box([px0-0.5, rim, cable_z-8.6], [px0+ch_tongue, rim+1.2, cable_z+7.6]);        // tongue
			box([CX0+0.3, rim, cable_z+7], [CX0+9.3, rim+2.4, ch_boss_z+5]);                 // screw tab
		}
		box([CX0-1, rim+1.2, cable_z-7], [px0, rim+7, cable_z+6]);
		translate([ch_boss_x, 0, ch_boss_z]) { ycyl(m3, rim-1, rim+3); csink_y(rim+2.4, 1); }
	}

// badge logo mark + text, extruded along +Y from the front face plane
module logo_2d_extrude(h)
	translate([badge_x0, 0, band_mid]) rotate([90,0,0]) mirror([0,0,1])
		linear_extrude(h) {
			if (logo_mark) translate([0, -logo_mark_h/2]) resize([0, logo_mark_h], auto=true) import("assets/logo_mark.svg");
			translate([mark_w, 0]) text(badge_text, size=badge_size, font="Liberation Sans:style=Bold", valign="center");
		}

// anti-lift discs on the front face plane: outer corner + both seam ends of the quarter's L
module bezel_ears(i, j) {
	xo = i==0 ? X0 : X1;  zo = j==0 ? Z0 : Z1;
	for (p = [[xo, zo], [split_x, zo], [xo, split_z]])
		translate([p[0], -ft, p[1]]) rotate([-90,0,0]) cylinder(d=ear_d, h=ear_h);
}

// coloured inlay that fills the badge pocket (same frame as the bezel)
module logo_inlay() translate([0, -ft, 0]) logo_2d_extrude(badge_depth);

// insert + countersink + VESA standoff test coupon (print flat)
module test_coupon()
	difference() {
		union() {
			cube([40, 20, plate_t]);
			translate([30, 10, plate_t-0.01]) cylinder(d=10, h=pc_gap);
		}
		translate([10, 10, plate_t-ins_h]) cylinder(d=ins_d, h=ins_h+0.1);
		translate([30, 10, -1]) cylinder(d=vesa_d, h=plate_t+pc_gap+2);
		translate([30, 10, -0.01]) cylinder(d1=m3_head, d2=m3, h=(m3_head-m3)/2);
		translate([20, 10, -1]) cylinder(d=m3, h=plate_t+2);
		translate([20, 10, -0.01]) cylinder(d1=m3_head, d2=m3, h=(m3_head-m3)/2);
	}

module assembly(k = asm_step) {
	if (k >= 1) color(beige) bezel();
	if (k >= 1) color("#4a4d50") logo_inlay();
	if (k >= 2) color("#1c1c1c") union() { box([0,0,0],[mon_w,mon_t_top,mon_h]); box([0,0,0],[mon_w,mon_t_bot,mon_step_h]); }
	if (k >= 3) color(grey) plate();
	if (k >= 3) color(grey) cover();
	if (k >= 4) color(grey) channel();
	if (k >= 5) color("#3a3d40") box([pcx0, y_pc, pcz0], [pcx0+pc, y_pc+pc_h, pcz0+pc]);
	if (k >= 6) color(beige) hump();
	if (k >= 7) color(grey) stand_placed(true);
}

// print orientations
module bed_front_down() rotate([90,0,0]) translate([0, ft, 0]) children();
module bed_back_down(yb) rotate([-90,0,0]) translate([0, -yb, 0]) children();

qi = [[0,0],[1,0],[0,1],[1,1]];
function qn(s) = ord(s[len(s)-1]) - 48;

if (part == "assembly") assembly();
else if (part == "logo_inlay") bed_front_down() logo_inlay();
else if (part == "test_bezel") bed_front_down() intersection() { bezel(); box([mon_w-40, -50, Z0-10], [X1+1, 50, mon_step_h+15]); }
else if (part == "test_coupon") test_coupon();
else if (part[0]=="b") let(q = qi[qn(part)])
	bed_front_down() union() {
		quarter(q[0], q[1], split_x, split_z) bezel();
		if (ears) bezel_ears(q[0], q[1]);
	}
else if (part == "channel") rotate([90,0,0]) translate([0, -rim, 0]) channel();
else if (part[0]=="c") let(q = qi[qn(part)])
	bed_back_down(rim) quarter(q[0], q[1], csplit_x, csplit_z) cover();
else if (part == "plate") rotate([90,0,0]) translate([0, -rim, 0]) plate();
else if (part == "hump")  bed_back_down(hy1) hump();
else if (part == "stand") translate([0,0,stand_w/2]) rotate([0,90,0]) stand_local();
