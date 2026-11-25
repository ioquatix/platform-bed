// Variant 2: the mattress sits directly on top of a thin, floating deck.
//
// The deck is a "picture frame" of 200x25 laid flat, with the 50x25 slats inside it, flush with the
// top. There are no aprons: from the side you see the mattress, a 20mm reveal, the 19mm deck edge,
// and everything else is set back in shadow.
//
// Under the deck, 100x50 bearers sit on edge straddling every joint between the flat boards and the
// slats (half under each, like a deck joist under a butt joint). 100x100 legs rise to the underside
// of the deck beside the side bearers. A hidden 100x50 rim, set back under each side edge, carries the
// outer half of the flat side boards and is bolted to the legs, so each leg is sandwiched rim|leg|bearer.
// At each end a single 100x50 apron: at the head between the legs, flush against the headboard; at the
// foot across the full width in front of the legs, set back like the side rims.
// The head end isn't set back, so the detachable headboard bolts to the head legs as before.
//
// All dimensions in mm. Axes: X = across the bed, Y = head (0) -> foot, Z = up.
// Timber sizes are *dressed* (DAR): 200x25 -> ~190x19, 100x50 -> ~90x45, 100x100 -> ~90x90,
// 50x25 -> ~42x19. Measure what you buy and update below.

/* [Mattress] */
mattress_w = 1800;
mattress_l = 2000;
mattress_h = 150;
mattress_r = 50;              // corner radius (seen from above)

/* [Deck] */
deck_corner_r = 50;           // radius on the two foot corners of the flat border
overhang = -20;               // how far the frame sticks out past the mattress at the sides + foot
                              // (negative = mattress overhangs); the head end is flush against the headboard

/* [Timber (dressed sizes)] */
board_h = 190;                // 200x25
board_t = 19;
post_w = 90;                  // 100x50
post_t = 45;
leg_w = 90;                   // 100x100
slat_w = 42;                  // 50x25
slat_t = 19;

/* [Heights] */
deck_bottom = 500;            // underside of the flat boards / slats

/* [Slats] */
slats = 20;                   // number of slats, spread evenly between the flat head and foot boards
slat_target_centres = 100;    // used when slats = 0: pick a count giving roughly these centres

/* [Headboard] */
headboard_boards = 3;
headboard_clearance = 150;    // gap from the top of the deck to the bottom of the headboard boards
headboard_gap = 10;

/* [Legs] */
side_mid_legs = false;        // extra legs halfway along each side (not needed structurally)
centre_end_legs = false;      // extra legs under the ends of the spine (its ends sit on the head/foot rims)

/* [Drawers] */
drawer_depth = 720;           // overall, including the 19mm front
drawer_box_h = 160;
castor_h = 25;

/* [Bedside cabinets] */
show_cabinets = false;
cabinet_bottom = 210;         // wall-hung; the bed drawers slide out underneath
cabinet_w = 450;
cabinet_side_gap = 30;
cabinet_back_t = 6;
cabinet_drawer_open = 0;

/* [Display] */
show_mattress = true;
show_drawers = false;
show_slats = true;
show_deck = true;
drawer_open = 0;              // how far the left-hand drawers are pulled out (mm)
explode = 0;                  // how far the headboard is pulled away (mm)

// ---------------------------------------------------------------- derived
W = mattress_w + 2 * overhang;          // outer width of the deck
L = mattress_l + overhang;              // outer length of the deck (flush with the mattress at the head)
t = board_t;
deck_top = deck_bottom + t;
bearer_bottom = deck_bottom - post_w;

bearer_x = W/2 - board_h;               // centre of the side bearers = joint between flat board and slat ends

// legs stand against the outside of the side bearers, the rim against the outside of the legs
leg_x0 = bearer_x + post_t/2;           // inner face of the side legs
leg_inset = W/2 - (leg_x0 + leg_w);     // outer face of the legs, in from the deck edge (77.5)
rim_inset = leg_inset - post_t;         // outer face of the hidden rim, in from the deck edge (32.5)
assert(rim_inset > 10, "Flat boards too narrow for bearer + leg + rim");

head_leg_y = 0;                                    // head legs: flush with the head end (headboard bolts to them)
foot_leg_y = L - leg_inset - leg_w;                // foot legs: set back like the sides
mid_y = (head_leg_y + leg_w + foot_leg_y) / 2 - leg_w/2;   // halfway between the head and foot legs
opening = side_mid_legs ? mid_y - (head_leg_y + leg_w) : foot_leg_y - (head_leg_y + leg_w);
side_leg_ys = side_mid_legs ? [head_leg_y, mid_y, foot_leg_y] : [head_leg_y, foot_leg_y];
// centre legs under the spine; the optional end ones sit just inside the head and foot aprons
// the middle one is centred between the outer legs (not the deck), lined up with the split between the drawers
centre_leg_ys = centre_end_legs ? [head_leg_y + post_t, mid_y, L - leg_inset - leg_w] : [mid_y];

slat_len = W - 2 * board_h;
slat_zone = L - 2 * board_h;
slat_count = slats > 0 ? slats : round((slat_zone - (slat_target_centres - slat_w)) / slat_target_centres);
slat_gap = (slat_zone - slat_count * slat_w) / (slat_count + 1);

headboard_bottom = deck_top + headboard_clearance;
headboard_panel_h = headboard_boards * board_h + (headboard_boards - 1) * headboard_gap;
headboard_top = headboard_bottom + headboard_panel_h;
headboard_w = max(W, mattress_w);

// two drawers per side: one per opening, or side by side in the single long opening
drawer_box_w = side_mid_legs ? opening - 20 : (opening - 30) / 2;
drawer_front_x = W/2 - leg_inset;       // drawer fronts flush with the outer face of the legs
assert(castor_h + drawer_box_h <= bearer_bottom - 10, "Drawers won't clear the rim");
assert(castor_h + drawer_box_h <= cabinet_bottom - 10, "Drawers won't clear the bedside cabinets");
assert(drawer_front_x - drawer_depth > leg_w/2 + 10, "Drawers too deep - they hit the centre legs");

// ---------------------------------------------------------------- colours
c_flat = [0.82, 0.65, 0.46];
c_board = [0.78, 0.60, 0.42];
c_post = [0.70, 0.52, 0.35];
c_slat = [0.88, 0.75, 0.55];
c_front = [0.74, 0.56, 0.38];
c_box = [0.85, 0.80, 0.70];
c_mattress = [0.95, 0.95, 0.97, 0.55];
c_cleat = [0.60, 0.45, 0.30];
c_ply = [0.90, 0.85, 0.72];

module part(c, pos, size) { color(c) translate(pos) cube(size); }

// ---------------------------------------------------------------- deck
module deck_frame() {
	// flat 200x25 "picture frame"; shown butt-jointed, mitre the corners for the cleanest look
	// side boards run full length, so they carry the rounded foot corners
	r = deck_corner_r;
	for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0])
		color(c_flat) translate([0, 0, deck_bottom]) linear_extrude(t) hull() {
			translate([W/2 - board_h, 0]) square([board_h, L - r]);
			translate([W/2 - board_h, 0]) square([board_h - r, L]);
			translate([W/2 - r, L - r]) circle(r = r, $fn = 48);
		}
	for (y = [0, L - board_h])
		part(c_flat, [-W/2 + board_h, y, deck_bottom], [W - 2 * board_h, board_h, t]);
}

module slats() {
	for (i = [0 : slat_count - 1])
		part(c_slat, [-slat_len/2, board_h + slat_gap + i * (slat_w + slat_gap), deck_bottom], [slat_len, slat_w, slat_t]);
}

// ---------------------------------------------------------------- structure
// Each member gets its own shade so neighbouring parts are easy to tell apart:
// lengthwise (Y) = warm browns, crosswise (X) = reddish, legs (Z) = grey-browns.
c_rim_l = [0.50, 0.34, 0.20];    c_rim_r = [0.58, 0.40, 0.24];
c_bearer_l = [0.74, 0.55, 0.30]; c_bearer_r = [0.82, 0.62, 0.36];
c_spine = [0.92, 0.74, 0.46];
c_head_apron = [0.62, 0.28, 0.22];
c_foot_apron = [0.70, 0.33, 0.26];
c_legs = [[0.42, 0.38, 0.34], [0.50, 0.45, 0.40], [0.58, 0.52, 0.46], [0.66, 0.60, 0.54], [0.36, 0.32, 0.28], [0.46, 0.40, 0.34]];

foot_apron_y = L - leg_inset;            // single 100x50 across the foot, in front of the foot legs, rim edge to rim edge
head_apron_y = head_leg_y;                    // single 100x50 across the head, flush with the head end (against the headboard)

module bearers() {
	// side bearers + spine run from the head apron to the foot apron
	for (x = [-bearer_x, 0, bearer_x])
		part(x < 0 ? c_bearer_l : x > 0 ? c_bearer_r : c_spine, [x - post_t/2, head_apron_y + post_t, bearer_bottom], [post_t, foot_apron_y - head_apron_y - post_t, post_w]);
}

module rim() {
	// hidden 100x50 on edge under the outer half of the flat side boards, set back in the shadow;
	// stops flush with the foot face of the foot legs
	for (s = [-1, 1])
		part(s < 0 ? c_rim_l : c_rim_r, [s > 0 ? W/2 - leg_inset : -W/2 + rim_inset, 0, bearer_bottom], [post_t, L - leg_inset, post_w]);
	// foot apron: one 100x50 across the full width in front of the foot legs, covering the ends of the
	// side rims, so the shadow line is the same all round
	part(c_foot_apron, [-W/2 + rim_inset, foot_apron_y, bearer_bottom], [W - 2 * rim_inset, post_t, post_w]);
	// head apron: one 100x50 between the head legs, flush with the head end so it sits against the headboard
	part(c_head_apron, [-leg_x0, head_apron_y, bearer_bottom], [2 * leg_x0, post_t, post_w]);
}

module legs() {
	// 100x100 up to the underside of the deck, sandwiched between bearer and rim
	for (i = [0 : len(side_leg_ys) - 1]) for (s = [-1, 1])
		part(c_legs[(2 * i + (s > 0 ? 1 : 0)) % len(c_legs)], [s > 0 ? leg_x0 : -leg_x0 - leg_w, side_leg_ys[i], 0], [leg_w, leg_w, deck_bottom]);
	// centre legs: full height to the underside of the slats, with a 45 x 90 slot (bridle) cut in the
	// top so the spine drops in; the two 22.5mm cheeks either side carry the slats as well
	for (i = [0 : len(centre_leg_ys) - 1]) {
		y = centre_leg_ys[i];
		difference() {
			part(c_legs[(i + 4) % len(c_legs)], [-leg_w/2, y, 0], [leg_w, leg_w, deck_bottom]);
			translate([-post_t/2, y - 1, bearer_bottom]) cube([post_t, leg_w + 2, post_w + 1]);
		}
	}
}

// ---------------------------------------------------------------- headboard
// The posts bolt straight onto the head legs (no spacers). The boards are fixed to the front of the
// posts, so they sit over the head end of the futon, starting headboard_clearance above the deck.
module headboard() {
	translate([0, -explode, 0]) {
		for (i = [0 : headboard_boards - 1])
			part(c_board, [-headboard_w/2, 0, headboard_bottom + i * (board_h + headboard_gap)], [headboard_w, t, board_h]);
		// posts line up with the head legs
		for (s = [-1, 1])
			part(c_post, [s > 0 ? leg_x0 : -leg_x0 - leg_w, -post_t, 0], [leg_w, post_t, headboard_top]);
		part(c_post, [-post_w/2, -post_t, headboard_bottom], [post_w, post_t, headboard_panel_h]);
	}
}

// bolts: post, into the head leg
module headboard_bolts() {
	for (s = [-1, 1]) for (z = [deck_bottom - 200, deck_bottom - 70])
		color("silver") translate([s * (leg_x0 + leg_w/2), -post_t - 15 - explode, z])
			rotate([-90, 0, 0]) cylinder(d = 10, h = post_t + leg_w + 10, $fn = 16);
}

// ---------------------------------------------------------------- drawers
// plain boxes on castors, set back in the shadow with their fronts flush with the legs
module drawer(s, i) {
	box_y = side_mid_legs ? (i == 0 ? head_leg_y + leg_w : mid_y + leg_w) + 10
	                      : head_leg_y + leg_w + 10 + i * (drawer_box_w + 10);
	pull = (s < 0) ? drawer_open : 0;
	translate([s * pull, 0, 0]) mirror([s < 0 ? 1 : 0, 0, 0]) {
		part(c_box, [drawer_front_x - drawer_depth, box_y, castor_h], [drawer_depth - t, drawer_box_w, drawer_box_h]);
		part(c_front, [drawer_front_x - t, box_y, castor_h], [t, drawer_box_w, drawer_box_h]);
	}
}

module drawers() { for (s = [-1, 1]) for (i = [0, 1]) drawer(s, i); }

// ---------------------------------------------------------------- bedside cabinets
// wall-hung; the open shelf lines up with the bottom headboard board, the drawer with the second
wall_y = -post_t;
cabinet_d = 2 * board_h;
cabinet_shelf_top = cabinet_bottom + board_h;
cabinet_top = cabinet_bottom + 2 * board_h + headboard_gap;
cabinet_drawer_bottom = cabinet_shelf_top + headboard_gap;
cabinet_inner_w = cabinet_w - 2 * t;
cabinet_back_y = t;
cabinet_drawer_h = cabinet_top - t - cabinet_shelf_top - 15;
cabinet_drawer_w = cabinet_inner_w - 2 * 13;
cabinet_drawer_d = cabinet_d - cabinet_back_y - cabinet_back_t - 10;
cleat_h = 90;

module cabinet() {
	w = cabinet_w;
	for (x = [0, w - t])
		part(c_board, [x, 0, cabinet_bottom], [t, cabinet_d, cabinet_top - cabinet_bottom]);
	for (z = [cabinet_bottom, cabinet_shelf_top - t, cabinet_top - t])
		part(c_board, [t, 0, z], [cabinet_inner_w, cabinet_d, t]);
	part(c_ply, [t, cabinet_back_y, cabinet_bottom + t], [cabinet_inner_w, cabinet_back_t, cabinet_top - cabinet_bottom - 2 * t]);
	part(c_cleat, [t, 0, cabinet_top - t - cleat_h], [cabinet_inner_w, cabinet_back_y, cleat_h]);
	translate([0, cabinet_drawer_open, 0]) {
		part(c_front, [0, cabinet_d, cabinet_drawer_bottom], [w, t, cabinet_top - cabinet_drawer_bottom]);
		part(c_box, [(w - cabinet_drawer_w) / 2, cabinet_d - cabinet_drawer_d, cabinet_shelf_top + 5], [cabinet_drawer_w, cabinet_drawer_d, cabinet_drawer_h]);
	}
}

module cabinets() {
	for (s = [-1, 1])
		translate([s * (headboard_w/2 + cabinet_side_gap), wall_y, 0])
			mirror([s < 0 ? 1 : 0, 0, 0]) cabinet();
}

module mattress() {
	r = mattress_r;
	color(c_mattress) translate([0, 0, deck_top]) hull()
		for (x = [-mattress_w/2 + r, mattress_w/2 - r], y = [r, mattress_l - r])
			translate([x, y, 0]) cylinder(r = r, h = mattress_h, $fn = 48);
}

// ---------------------------------------------------------------- assembly
if (show_deck) deck_frame();
if (show_slats) slats();
bearers();
rim();
legs();
headboard();
headboard_bolts();
if (show_drawers) drawers();
if (show_cabinets) cabinets();
if (show_mattress) mattress();

// ---------------------------------------------------------------- cut list
echo(str("Deck ", W, " x ", L, " under a ", mattress_w, " x ", mattress_l, " mattress (", -overhang, " mm reveal at sides + foot), headboard adds ", post_t, " behind"));
echo(str("Deck top ", deck_top, ", mattress top ", deck_top + mattress_h, ", headboard boards ", headboard_bottom, "-", headboard_top));
echo(str("From the deck edge: rim set back ", rim_inset, ", legs set back ", leg_inset, " (", leg_inset - overhang, " from the mattress edge) at the sides + foot"));
echo(str("Drawer opening", side_mid_legs ? "s " : " (one per side) ", opening, " mm; slats ", slat_count, " with ", slat_gap, " mm gaps (centres ", slat_w + slat_gap, ")"));
echo("--- 200x25 ---");
echo(str("Flat side boards       2 x ", L));
echo(str("Flat head/foot boards  2 x ", W - 2 * board_h));
echo(str("Headboard boards       ", headboard_boards, " x ", headboard_w));
echo(str("Drawer fronts          4 x ", drawer_box_w, " (ripped to ", drawer_box_h, ")"));
echo("--- 100x100 ---");
echo(str("Outer legs             ", 2 * len(side_leg_ys), " x ", deck_bottom, side_mid_legs ? " (2 head, 2 mid, 2 foot)" : " (2 head, 2 foot)"));
echo(str("Centre legs            ", len(centre_leg_ys), " x ", deck_bottom, " (slot ", post_t, " wide x ", post_w, " deep in the top for the spine)"));
echo("--- 100x50 ---");
echo(str("Side bearers + spine   3 x ", foot_apron_y - head_apron_y - post_t));
echo(str("Side rims              2 x ", L - leg_inset));
echo(str("Foot apron             1 x ", W - 2 * rim_inset));
echo(str("Head apron             1 x ", 2 * leg_x0));
echo(str("Headboard posts        2 x ", headboard_top));
echo(str("Headboard stile        1 x ", headboard_panel_h));
echo("--- 50x25 ---");
echo(str("Slats                  ", slat_count, " x ", slat_len));
echo(str("--- Drawer boxes: 4 x ", drawer_box_w, " W x ", drawer_depth, " D x ", drawer_box_h, " H on ", castor_h, "mm castors"));
if (show_cabinets) {
	echo(str("--- Bedside cabinets (x2): each ", cabinet_w, " W x ", cabinet_d + t, " D, hung ", cabinet_bottom, "-", cabinet_top));
	echo(str("200x25 sides           8 x ", cabinet_top - cabinet_bottom, " (edge-glued pairs)"));
	echo(str("200x25 top/shelf/base  12 x ", cabinet_inner_w, " (edge-glued pairs)"));
	echo(str("200x25 drawer fronts   2 x ", cabinet_w));
	echo(str("200x25 French cleats   2 x ", cabinet_inner_w));
}
