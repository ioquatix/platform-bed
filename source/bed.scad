// Modern platform bed with under-bed drawers and a detachable headboard.
// All dimensions in mm. Axes: X = across the bed, Y = head (0) -> foot, Z = up.
//
// Timber sizes are *dressed* (DAR) sizes. In NZ the nominal sizes usually come out as:
//   200x25 -> ~190x19, 100x50 -> ~90x45, 50x25 -> ~42x19
// Measure what you actually buy and update the values below; everything else follows.

/* [Mattress] */
mattress_w = 1800;
mattress_l = 2000;
mattress_h = 250;
mattress_clearance = 15;      // total slack in each direction, so the mattress drops in easily

/* [Timber (dressed sizes)] */
board_h = 190;                // 200x25
board_t = 19;
post_w = 90;                  // 100x50
post_t = 45;
slat_w = 42;                  // 50x25
slat_t = 19;

/* [Heights] */
rail_top = 400;               // top of the rails, from the floor
lip = 25;                     // how far the rail stands above the slats (locates the mattress)

/* [Slats] */
slats = 20;                   // number of slats, spread evenly; 0 = fewest that keep gaps <= slat_max_gap
slat_max_gap = 70;            // most mattress warranties want gaps of 70-75mm or less
slat_centres = 100;           // centre-to-centre spacing; 0 = spread evenly over the full length
slat_first = 50;              // centre of the first slat, measured from the inside of the head rail

/* [Headboard] */
headboard_boards = 4;
headboard_gap = 10;           // shadow gap between boards

/* [Drawers] */
drawer_gap = 3;               // gap between drawer fronts
show_foot_panel = true;       // 200x25 panel under the foot rail, hides the drawer boxes from the end
drawer_depth = 780;           // box depth, behind the front
drawer_box_h = 160;
castor_h = 25;

/* [Bedside cabinets] */
show_cabinets = true;
cabinet_w = 450;
cabinet_side_gap = 30;        // gap between the bed and each cabinet
cabinet_back_t = 6;           // ply back
cabinet_drawer_open = 0;      // how far the cabinet drawers are pulled out (mm)

/* [Display] */
show_mattress = true;
show_drawers = true;
drawer_open = 0;              // how far the left-hand drawers are pulled out (mm)
explode = 0;                  // how far the headboard is pulled away (mm) - shows it is separate

// ---------------------------------------------------------------- derived
inner_w = mattress_w + mattress_clearance;
inner_l = mattress_l + mattress_clearance;
outer_w = inner_w + 2 * board_t;
outer_l = inner_l + 2 * board_t;

rail_bottom = rail_top - board_h;
slat_top = rail_top - lip;
slat_bottom = slat_top - slat_t;
leg_h = slat_bottom;                 // legs stop under the slats so the slats bear on them

spine_bottom = slat_bottom - post_w; // centre beam: 100x50 on edge under the slats
centre_leg_h = spine_bottom;

opening = (inner_l - 3 * post_t) / 2;  // clear opening between legs along each side

slat_count = slats > 0 ? slats : ceil((inner_l - slat_w) / (slat_w + slat_max_gap)) + 1;
slat_pitch = slat_centres > 0 ? slat_centres : (inner_l - slat_w) / (slat_count - 1);
slat_start = slat_centres > 0 ? slat_first - slat_w / 2 : 0;   // edge of the first slat
slat_end = slat_start + (slat_count - 1) * slat_pitch + slat_w;  // far edge of the last slat
assert(slat_end <= inner_l, str("Slats overrun the foot rail by ", slat_end - inner_l, "mm"));
slat_len = inner_w - 5;

headboard_panel_h = headboard_boards * board_h + (headboard_boards - 1) * headboard_gap;
headboard_bottom = rail_top + headboard_gap;
headboard_top = headboard_bottom + headboard_panel_h;

// drawer fronts and the foot panel are full-width 200x25, hung a shadow gap below the rails
drawer_front_h = board_h;
drawer_floor_gap = rail_bottom - drawer_gap - drawer_front_h;
// fronts run from the head rail plane to just short of the foot panel, which covers their ends
drawer_front_w = (inner_l + board_t - 3 * drawer_gap + (show_foot_panel ? 0 : board_t)) / 2;
assert(drawer_floor_gap >= 5, "Not enough room under the rails for full-height drawer fronts");
drawer_box_w = opening - 20;

// ---------------------------------------------------------------- colours
c_board = [0.78, 0.60, 0.42];
c_post = [0.70, 0.52, 0.35];
c_slat = [0.88, 0.75, 0.55];
c_front = [0.74, 0.56, 0.38];
c_box = [0.85, 0.80, 0.70];
c_mattress = [0.95, 0.95, 0.97, 0.55];

module part(c, pos, size) { color(c) translate(pos) cube(size); }

// ---------------------------------------------------------------- frame
module rails() {
	// head and foot rails run the full outer width; side rails sit between them
	part(c_board, [-outer_w/2, -board_t, rail_bottom], [outer_w, board_t, board_h]);
	part(c_board, [-outer_w/2, inner_l, rail_bottom], [outer_w, board_t, board_h]);
	for (s = [-1, 1])
		part(c_board, [s > 0 ? inner_w/2 : -outer_w/2, 0, rail_bottom], [board_t, inner_l, board_h]);
}

module legs() {
	// corner + mid legs, 45mm along the bed so the drawer openings are as wide as possible
	for (s = [-1, 1]) for (y = [0, inner_l/2 - post_t/2, inner_l - post_t])
		part(c_post, [s > 0 ? inner_w/2 - post_w : -inner_w/2, y, 0], [post_w, post_t, leg_h]);
}

module cleats() {
	// 100x50 on edge, glued + screwed to the inside of the side rails, between the legs
	for (s = [-1, 1]) for (y = [post_t, inner_l/2 + post_t/2])
		part(c_post, [s > 0 ? inner_w/2 - post_t : -inner_w/2, y, slat_bottom - post_w], [post_t, opening, post_w]);
}

module spine() {
	part(c_post, [-post_t/2, 0, spine_bottom], [post_t, inner_l, post_w]);
	for (y = [0, inner_l/2 - post_w/2, inner_l - post_w])
		part(c_post, [-post_t/2, y, 0], [post_t, post_w, centre_leg_h]);
}

module slats() {
	for (i = [0 : slat_count - 1])
		part(c_slat, [-slat_len/2, slat_start + i * slat_pitch, slat_bottom], [slat_len, slat_w, slat_t]);
}

// ---------------------------------------------------------------- headboard
module headboard() {
	translate([0, -explode, 0]) {
		for (i = [0 : headboard_boards - 1])
			part(c_board, [-outer_w/2, -board_t, headboard_bottom + i * (board_h + headboard_gap)], [outer_w, board_t, board_h]);
		// posts sit behind the head rail, lined up with the corner legs, and bolt through rail + leg
		for (s = [-1, 1])
			part(c_post, [s > 0 ? inner_w/2 - post_w : -inner_w/2, -board_t - post_t, 0], [post_w, post_t, headboard_top]);
		// centre stile stiffens the long boards
		part(c_post, [-post_w/2, -board_t - post_t, headboard_bottom], [post_w, post_t, headboard_panel_h]);
	}
}

// bolt positions (M8/M10 through post + head rail into the corner leg)
module headboard_bolts() {
	for (s = [-1, 1]) for (z = [rail_bottom + 45, rail_bottom + 125])
		color("silver") translate([s * (inner_w/2 - post_w/2), -board_t - post_t - 15 - explode, z])
			rotate([-90, 0, 0]) cylinder(d = 10, h = board_t + post_t + 60, $fn = 16);
}

// ---------------------------------------------------------------- drawers
module drawer(s, i) {
	y0 = -board_t + drawer_gap + i * (drawer_front_w + drawer_gap);
	box_y = post_t + i * (opening + post_t) + (opening - drawer_box_w) / 2;
	pull = (s < 0) ? drawer_open : 0;
	translate([s * pull, 0, 0]) {
		part(c_front, [s > 0 ? inner_w/2 : -outer_w/2, y0, drawer_floor_gap], [board_t, drawer_front_w, drawer_front_h]);
		part(c_box, [s > 0 ? inner_w/2 - drawer_depth : -inner_w/2, box_y, castor_h], [drawer_depth, drawer_box_w, drawer_box_h]);
	}
}

module drawers() { for (s = [-1, 1]) for (i = [0, 1]) drawer(s, i); }

// glued + screwed to the foot corner legs and the centre foot leg, so it's part of the foot end frame
module foot_panel() {
	part(c_board, [-outer_w/2, inner_l, drawer_floor_gap], [outer_w, board_t, drawer_front_h]);
}

// ---------------------------------------------------------------- bedside cabinets
// Wall-hung so the bed's head-end drawers can slide out underneath. The bands line up with the bed:
// open shelf = the rail (rail_bottom..rail_top), drawer front = the first headboard board.
wall_y = -board_t - post_t;                      // back of the headboard posts, i.e. the wall
cabinet_d = 2 * board_h;                         // carcass panels are two 200x25 edge-glued
cabinet_bottom = rail_bottom;
cabinet_top = headboard_bottom + board_h;
cabinet_inner_w = cabinet_w - 2 * board_t;
cabinet_back_y = board_t;                        // back is recessed to hide the French cleat
cabinet_drawer_h = cabinet_top - board_t - rail_top - 15;
cabinet_drawer_w = cabinet_inner_w - 2 * 13;     // 12.7mm side-mount runners
cabinet_drawer_d = cabinet_d - cabinet_back_y - cabinet_back_t - 10;
cleat_h = 90;
c_cleat = [0.60, 0.45, 0.30];
c_ply = [0.90, 0.85, 0.72];

module cabinet() {
	t = board_t;
	w = cabinet_w;
	// sides run the full height; top, divider and bottom sit between them
	for (x = [0, w - t])
		part(c_board, [x, 0, cabinet_bottom], [t, cabinet_d, cabinet_top - cabinet_bottom]);
	for (z = [cabinet_bottom, rail_top - t, cabinet_top - t])
		part(c_board, [t, 0, z], [cabinet_inner_w, cabinet_d, t]);
	part(c_ply, [t, cabinet_back_y, cabinet_bottom + t], [cabinet_inner_w, cabinet_back_t, cabinet_top - cabinet_bottom - 2 * t]);
	// French cleat pair (wall half + cabinet half), sits in the recess behind the back
	part(c_cleat, [t, 0, cabinet_top - t - cleat_h], [cabinet_inner_w, cabinet_back_y, cleat_h]);
	// drawer: single 200x25 front, overlaying the carcass, lined up with the first headboard board
	translate([0, cabinet_drawer_open, 0]) {
		part(c_front, [0, cabinet_d, headboard_bottom], [w, t, board_h]);
		part(c_box, [(w - cabinet_drawer_w) / 2, cabinet_d - cabinet_drawer_d, rail_top + 5], [cabinet_drawer_w, cabinet_drawer_d, cabinet_drawer_h]);
	}
}

module cabinets() {
	for (s = [-1, 1])
		translate([s * (outer_w/2 + cabinet_side_gap), wall_y, 0])
			mirror([s < 0 ? 1 : 0, 0, 0]) cabinet();
}

module mattress() {
	color(c_mattress) translate([-mattress_w/2, (inner_l - mattress_l)/2, slat_top]) cube([mattress_w, mattress_l, mattress_h]);
}

// ---------------------------------------------------------------- assembly
rails();
legs();
cleats();
spine();
slats();
headboard();
headboard_bolts();
if (show_drawers) drawers();
if (show_foot_panel) foot_panel();
if (show_cabinets) cabinets();
if (show_mattress) mattress();

// ---------------------------------------------------------------- cut list
echo(str("Outer footprint (bed only): ", outer_w, " x ", outer_l, " mm, headboard adds ", board_t + post_t, " mm behind"));
echo(str("Rail top ", rail_top, ", slat top ", slat_top, ", mattress top ", slat_top + mattress_h, ", headboard top ", headboard_top));
echo(str("Clear under rails: ", rail_bottom, " mm; drawer openings ", opening, " mm wide"));
echo("--- 200x25 ---");
echo(str("Head + foot rail      2 x ", outer_w));
echo(str("Side rails            2 x ", inner_l));
echo(str("Headboard boards      ", headboard_boards, " x ", outer_w));
echo(str("Drawer fronts         4 x ", drawer_front_w, " (", drawer_floor_gap, "mm off the floor)"));
if (show_foot_panel) echo(str("Foot panel            1 x ", outer_w));
echo("--- 100x50 ---");
echo(str("Corner + mid legs     6 x ", leg_h));
echo(str("Side cleats           4 x ", opening));
echo(str("Centre spine          1 x ", inner_l));
echo(str("Centre legs           3 x ", centre_leg_h));
echo(str("Headboard posts       2 x ", headboard_top));
echo(str("Headboard stile       1 x ", headboard_panel_h));
echo("--- 50x25 ---");
echo(str("Slats                 ", slat_count, " x ", slat_len, " (centres ", slat_pitch, ", gap ", slat_pitch - slat_w, ")"));
echo(str("  first slat ", slat_start, "mm from head rail, last slat ", inner_l - slat_end, "mm from foot rail"));
echo("--- Drawer boxes (ply or ripped 200x25) ---");
echo(str("4 boxes               ", drawer_box_w, " W x ", drawer_depth, " D x ", drawer_box_h, " H on ", castor_h, "mm castors"));
if (show_cabinets) {
	echo(str("--- Bedside cabinets (x2, mirror images) - each ", cabinet_w, " W x ", cabinet_d + board_t, " D x ", cabinet_top - cabinet_bottom, " H, hung ", cabinet_bottom, "-", cabinet_top, " off the floor ---"));
	echo(str("200x25 sides          8 x ", cabinet_top - cabinet_bottom, " (edge-glue in pairs -> ", cabinet_d, " deep panels)"));
	echo(str("200x25 top/shelf/base 12 x ", cabinet_inner_w, " (edge-glue in pairs)"));
	echo(str("200x25 drawer fronts  2 x ", cabinet_w));
	echo(str("200x25 French cleats  2 x ", cabinet_inner_w, " (rip each at 45 deg -> wall half + cabinet half)"));
	echo(str("6mm ply backs         2 x ", cabinet_inner_w, " x ", cabinet_top - cabinet_bottom - 2 * board_t));
	echo(str("Drawer boxes          2 x ", cabinet_drawer_w, " W x ", cabinet_drawer_d, " D x ", cabinet_drawer_h, " H on ", cabinet_drawer_d - 10 - (cabinet_drawer_d - 10) % 50, "mm side-mount runners"));
	echo(str("Open shelf clear height ", rail_top - board_t - cabinet_bottom - board_t));
}
