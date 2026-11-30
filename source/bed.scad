// Platform bed for an 1800 x 2000 futon, with a Japanese koshi headboard, four storage boxes on skids
// underneath, and two free-standing side tables to match.
//
// Base: the futon sits directly on a thin, floating deck - a "picture frame" of 200x25 laid flat with
// 50x25 slats inside it, flush with the top. Under the deck, 100x50 bearers on edge straddle the joints
// between the flat boards and the slats, with a spine down the middle. 100x100 legs rise to the underside
// of the deck beside the side bearers; a hidden 100x50 rim, set back under each side edge, carries the
// outer half of the flat side boards and is bolted to the legs (rim | leg | bearer). A 100x50 apron
// crosses each end: at the head between the legs (against the headboard), at the foot in front of the
// legs, set back like the rims. A centre leg with a slot in its top carries the middle of the spine.
//
// Headboard (koshi): close vertical 50x25 slats on two 50x25 rails, under a 100x50 cap laid flat that
// overhangs the ends with angled end cuts (after a torii's kasagi). Two 100x50 posts bolt to the head legs.
//
// Storage: four boxes - 200x25 front, sides and back on edge, a 12mm ply base, on two full-depth 50x25
// skids - sliding on the carpet. Two come out the sides (just past the side tables), two out the foot.
//
// Side tables: free-standing, on four 50x50 legs, with three tiers (floor, deck height, futon height) of
// two 200x25 boards each, and a short run of the headboard's slats under a smaller cap. The slats share
// the headboard's centres and carry on its rhythm across the gap.
//
// Use: open this file for the whole bed. parts/*.scad render one part each (and its cut list).
//
// All dimensions in mm. Axes: X = across the bed, Y = head (0) -> foot, Z = up.
// Timber sizes are *dressed* (DAR): 200x25 -> 190x19, 100x50 -> 90x45, 100x100 -> 90x90,
// 50x50 -> 45x45, 50x25 -> 42x19. Measure what you buy and update below.

/* [Futon] */
mattress_w = 1800;
mattress_l = 2000;
mattress_h = 150;
mattress_r = 50;              // corner radius (seen from above)

/* [Timber (dressed sizes)] */
board_h = 190;                // 200x25
board_t = 19;
post_w = 90;                  // 100x50
post_t = 45;
leg_w = 90;                   // 100x100
stick = 45;                   // 50x50
slat_w = 42;                  // 50x25
slat_t = 19;
ply_t = 12;                   // storage box bases

/* [Base] */
overhang = -20;               // frame past the futon at the sides + foot (negative = futon overhangs);
                              // the head end is flush against the headboard
deck_corner_r = 50;           // radius on the two foot corners of the flat border
deck_bottom = 440;            // underside of the deck -> 350 clear under the 100x50 frame, deck top 459,
                              // futon top 609
slats = 20;                   // deck slats, spread evenly between the flat head and foot boards

/* [Headboard] */
headboard_clearance = 150;    // from the top of the deck to the bottom of the slats (= futon top)
headboard_h = 590;            // bottom of the slats to the top of the cap
koshi_gap = 21;               // target gap between the slats (the count is rounded to finish flush)
cap_overhang = 100;           // cap runs past the slats at each end
cap_bevel = 30;               // end cuts: the top of the cap is this much longer than the bottom, each end

/* [Storage boxes] */
box_w = 700;                  // front, outside
box_d = 638;                  // front to back, outside (base 598 deep: two fit across a 1200 sheet)
box_base_gap = 0.5;           // fitting clearance around the ply base, each side
box_side_shift = 50;          // side boxes: this much further towards the foot than just clearing the tables

/* [Side tables] */
table_d = 419;                // out from the bed: 42 + n x the headboard's slat centres (7 slats)
table_back_h = 190;           // slatted back, from the top tier to the underside of its cap
table_floor_tier = true;      // a third tier just above the floor
table_cap_overhang = 40;      // the cap overhangs the outer end only
table_cap_bevel = 15;

/* [Display] */
show_futon = true;
show_base = true;
show_storage = true;
show_headboard = true;
show_tables = true;
box_open = 0;                 // how far the left-hand side box is pulled out
foot_open = 0;                // how far the foot boxes are pulled out
explode = 0;                  // how far the headboard is pulled away

// ---------------------------------------------------------------- derived
W = mattress_w + 2 * overhang;          // outer width of the deck
L = mattress_l + overhang;              // outer length of the deck (flush with the futon at the head)
t = board_t;
deck_top = deck_bottom + t;
bearer_bottom = deck_bottom - post_w;
floor_gap = 20;                         // tables' floor tier rails sit this far off the floor

bearer_x = W/2 - board_h;               // centre of the side bearers = joint between flat board and slat ends
leg_x0 = bearer_x + post_t/2;           // inner face of the side legs
leg_inset = W/2 - (leg_x0 + leg_w);     // outer face of the legs, in from the deck edge
rim_inset = leg_inset - post_t;         // outer face of the hidden rim, in from the deck edge
head_leg_y = 0;                         // head legs flush with the head end (the headboard bolts to them)
foot_leg_y = L - leg_inset - leg_w;     // foot legs set back like the sides
mid_y = (head_leg_y + leg_w + foot_leg_y) / 2 - leg_w/2;   // centre leg, halfway between
head_apron_y = head_leg_y;
foot_apron_y = L - leg_inset;

slat_len = W - 2 * board_h;
slat_zone = L - 2 * board_h;
slat_gap = (slat_zone - slats * slat_w) / (slats + 1);

headboard_bottom = deck_top + headboard_clearance;
headboard_top = headboard_bottom + headboard_h;
headboard_w = max(W, mattress_w);
post_top = headboard_top - post_t;                 // posts stop under the cap
koshi_n = round((headboard_w + koshi_gap) / (slat_w + koshi_gap));
koshi_pitch = (headboard_w - slat_w) / (koshi_n - 1);
koshi_len = post_top - headboard_bottom;
cap_len = headboard_w + 2 * cap_overhang;
bolt_zs = [deck_bottom - 200, deck_bottom - 70];

table_x0 = headboard_w/2 - slat_w + koshi_pitch;   // first slat one koshi gap past the last headboard slat
table_x1 = table_x0 + table_d;
table_w = 2 * board_h + 10;                        // along the bed: two boards with a 10mm gap
table_leg_y = -stick;                              // back legs against the wall, in line with the headboard posts
table_y0 = 0;                                      // tiers start at the front faces of the back legs
table_front_leg_y = table_y0 + table_w - stick;    // front legs under the front edge of the top
table_tops = [floor_gap + stick + t, deck_top, deck_top + mattress_h];   // floor, deck, futon
table_back_top = headboard_bottom + table_back_h;  // back legs stop under the cap
table_rail_len = table_front_leg_y - table_y0;
table_n = floor((table_d - slat_w) / koshi_pitch + 0.01) + 1;
table_tiers = table_floor_tier ? 3 : 2;

box_z0 = slat_t;                                   // walls sit on the skids
box_foot_front_y = L - leg_inset - leg_w;          // foot boxes: fronts in line with the inner faces of the foot legs
box_side_y0 = table_w + 10 + box_side_shift;       // side boxes start past the side tables
// one line for all four: the side boxes' fronts line up with the foot boxes' outer sides, splitting the
// slack between the foot legs and the centre leg, but never closer than 4mm to the middle
box_line_x = max(round((leg_x0 + box_d + leg_w / 2) / 2), box_w + 4);
box_foot_xs = [-box_line_x, box_line_x - box_w];
box_base = [box_w - 2 * t - 2 * box_base_gap, box_d - 2 * t - 2 * box_base_gap];

// ---------------------------------------------------------------- colours
c_flat = [0.82, 0.65, 0.46];
c_board = [0.78, 0.60, 0.42];
c_post = [0.70, 0.52, 0.35];
c_slat = [0.88, 0.75, 0.55];
c_front = [0.74, 0.56, 0.38];
c_ply = [0.90, 0.85, 0.72];
c_stick = [0.66, 0.50, 0.33];
c_mattress = [0.95, 0.95, 0.97, 0.55];
c_rim = [0.54, 0.37, 0.22];
c_bearer = [0.78, 0.58, 0.33];
c_spine = [0.92, 0.74, 0.46];
c_apron = [0.66, 0.30, 0.24];
c_leg = [0.48, 0.43, 0.38];

module part(c, pos, size) { color(c) translate(pos) cube(size); }

// cut list line: material, part, quantity, length, note
module cut(material, name, qty, len, note = "") {
	echo(str(material, "  ", name, ": ", qty, " x ", round(len * 10) / 10, note == "" ? "" : str("  (", note, ")")));
}

// ---------------------------------------------------------------- base
module deck_frame() {
	// flat 200x25 "picture frame"; side boards run full length and carry the rounded foot corners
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

module deck_slats() {
	for (i = [0 : slats - 1])
		part(c_slat, [-slat_len/2, board_h + slat_gap + i * (slat_w + slat_gap), deck_bottom], [slat_len, slat_w, slat_t]);
}

module frame() {
	// side bearers + spine, from the head apron to the foot apron
	for (x = [-bearer_x, 0, bearer_x])
		part(x == 0 ? c_spine : c_bearer, [x - post_t/2, head_apron_y + post_t, bearer_bottom], [post_t, foot_apron_y - head_apron_y - post_t, post_w]);
	// hidden rims under the outer half of the flat side boards, stopping flush with the foot face of the foot legs
	for (s = [-1, 1])
		part(c_rim, [s > 0 ? W/2 - leg_inset : -W/2 + rim_inset, 0, bearer_bottom], [post_t, L - leg_inset, post_w]);
	// foot apron across the full width in front of the foot legs; head apron between the head legs
	part(c_apron, [-W/2 + rim_inset, foot_apron_y, bearer_bottom], [W - 2 * rim_inset, post_t, post_w]);
	part(c_apron, [-leg_x0, head_apron_y, bearer_bottom], [2 * leg_x0, post_t, post_w]);
}

module legs() {
	for (y = [head_leg_y, foot_leg_y], s = [-1, 1])
		part(c_leg, [s > 0 ? leg_x0 : -leg_x0 - leg_w, y, 0], [leg_w, leg_w, deck_bottom]);
	// centre leg: a 45 x 90 slot (bridle) in the top takes the spine; the cheeks carry the slats too
	difference() {
		part(c_leg, [-leg_w/2, mid_y, 0], [leg_w, leg_w, deck_bottom]);
		translate([-post_t/2, mid_y - 1, bearer_bottom]) cube([post_t, leg_w + 2, post_w + 1]);
	}
}

module base() {
	echo("=== Base ===");
	echo(str("Deck ", W, " x ", L, " (", -overhang, " mm inside the futon at the sides and foot), top at ", deck_top, "; futon top ", deck_top + mattress_h, "; ", bearer_bottom, " clear under the frame"));
	cut("200x25", "flat side boards", 2, L, str("foot corners rounded r", deck_corner_r));
	cut("200x25", "flat head/foot boards", 2, W - 2 * board_h);
	cut("50x25", "deck slats", slats, slat_len, str(round(slat_gap * 10) / 10, " gaps, ", round((slat_w + slat_gap) * 10) / 10, " centres"));
	cut("100x50", "side bearers + spine", 3, foot_apron_y - head_apron_y - post_t);
	cut("100x50", "side rims", 2, L - leg_inset);
	cut("100x50", "foot apron", 1, W - 2 * rim_inset);
	cut("100x50", "head apron", 1, 2 * leg_x0);
	cut("100x100", "corner legs", 4, deck_bottom);
	cut("100x100", "centre leg", 1, deck_bottom, str(post_t, " x ", post_w, " slot in the top for the spine"));
	deck_frame();
	deck_slats();
	frame();
	legs();
}

// ---------------------------------------------------------------- headboard
module headboard() {
	echo("=== Headboard ===");
	echo(str("Slats ", headboard_bottom, "-", post_top, ", cap to ", headboard_top, " (", headboard_top - deck_top, " above the deck); ", koshi_n, " slats at ", round(koshi_pitch * 10) / 10, " centres, ", round((koshi_pitch - slat_w) * 10) / 10, " gaps"));
	cut("100x50", "posts", 2, post_top, "bolted to the head legs");
	cut("100x50", "cap", 1, cap_len, str("laid flat, ends cut back ", cap_bevel, " underneath"));
	cut("50x25", "rails", 2, headboard_w);
	cut("50x25", "slats", koshi_n, koshi_len);
	echo(str("Hardware  M10 bolts: 4 x ~", ceil((post_t + leg_w + 20) / 10) * 10, " with washers"));
	translate([0, -explode, 0]) {
		// two rails across the front of the posts, one at each end of the slats
		for (z = [headboard_bottom, post_top - slat_w])
			part(c_post, [-headboard_w/2, 0, z], [headboard_w, slat_t, slat_w]);
		// slats on the rails, finishing flush with the rail ends
		for (i = [0 : koshi_n - 1])
			part(c_board, [-headboard_w/2 + i * koshi_pitch, slat_t, headboard_bottom], [slat_w, slat_t, koshi_len]);
		// cap: 100x50 laid flat on the posts, overhanging the ends, with angled end cuts
		color(c_post) hull() {
			translate([-cap_len/2, -post_t, headboard_top - 1]) cube([cap_len, post_w, 1]);
			translate([-cap_len/2 + cap_bevel, -post_t, post_top]) cube([cap_len - 2 * cap_bevel, post_w, 1]);
		}
		// posts, in line with the head legs
		for (s = [-1, 1])
			part(c_post, [s > 0 ? leg_x0 : -leg_x0 - leg_w, -post_t, 0], [leg_w, post_t, post_top]);
		// bolts through the posts into the head legs
		for (s = [-1, 1], z = bolt_zs)
			color("silver") translate([s * (leg_x0 + leg_w/2), -post_t - 15, z])
				rotate([-90, 0, 0]) cylinder(d = 10, h = post_t + leg_w + 10, $fn = 16);
	}
}

// ---------------------------------------------------------------- storage
// One box in its own frame: front face at u = 0 facing +u, body back to u = -box_d, v from 0 to box_w.
// The front runs the full width, the sides butt in behind it, the back fits between the sides; the base
// sits inside the walls; the skids run the full depth under the sides, and everything screws down into them.
module storage_box(pull = 0) {
	translate([pull, 0, 0]) {
		part(c_front, [-t, 0, box_z0], [t, box_w, board_h]);
		for (v = [0, box_w - t])
			part(c_front, [-box_d, v, box_z0], [box_d - t, t, board_h]);
		part(c_front, [-box_d, t, box_z0], [t, box_w - 2 * t, board_h]);
		part(c_ply, [-box_d + t + box_base_gap, t + box_base_gap, box_z0], [box_base[1], box_base[0], ply_t]);
		for (v = [0, box_w - slat_w])
			part(c_slat, [-box_d, v, 0], [box_d, slat_w, slat_t]);
	}
}

module storage() {
	assert(box_z0 + board_h <= bearer_bottom - 10, "Boxes won't clear the frame");
	assert(box_line_x <= leg_x0 - 5, "Foot boxes rub the foot legs");
	assert(box_line_x - box_d >= leg_w / 2 + 5, "Side boxes hit the centre leg");
	assert(box_side_y0 + box_w + 10 <= box_foot_front_y - box_d, "Side boxes overlap the foot boxes");
	assert(box_foot_front_y - box_d >= mid_y + leg_w + 5, "Foot boxes hit the centre leg");
	echo("=== Storage boxes (make 4) ===");
	echo(str("Each ", box_w, " x ", box_d, " x ", box_z0 + board_h, " outside, ", box_w - 2 * t, " x ", box_d - 2 * t, " x ", board_h - ply_t, " inside (about ", round((box_w - 2 * t) * (box_d - 2 * t) * (board_h - ply_t) / 1e6), " L); ", leg_x0 - box_line_x, " mm inside the legs"));
	cut("200x25", "front", 1, box_w);
	cut("200x25", "sides", 2, box_d - t, "on edge");
	cut("200x25", "back", 1, box_w - 2 * t, "on edge");
	echo(str(ply_t, "mm ply  base: 1 x ", box_base[0], " x ", box_base[1], "  (four from one 2400 x 1200 sheet)"));
	cut("50x25", "skids", 2, box_d, "full depth, glide tape underneath");
	// out the sides, just past the side tables (the left one pulls out with box_open)
	for (s = [-1, 1])
		mirror([s < 0 ? 1 : 0, 0, 0]) translate([box_line_x, box_side_y0, 0]) storage_box(s < 0 ? box_open : 0);
	// out the foot, between the foot legs
	for (x = box_foot_xs)
		translate([x + box_w, box_foot_front_y, 0]) rotate([0, 0, 90]) storage_box(foot_open);
}

// ---------------------------------------------------------------- side tables
// s = 1: right of the bed (looking from the foot), s = -1: left. cuts = false skips the cut list.
module table(s = 1, cuts = true) {
	assert(table_d - slat_w - (table_n - 1) * koshi_pitch < 2, "table_d doesn't fit a whole number of slats - use 42 + n x the headboard centres");
	assert(table_x0 >= mattress_w/2 + 5, "Side table hits the futon");
	if (cuts) {
		echo("=== Side table (make 2) ===");
		echo(str("Each ", table_d, " x ", table_w + stick, " (top ", table_d, " x ", table_w, "), tiers at ", table_floor_tier ? str(table_tops[0], ", ") : "", table_tops[1], " and ", table_tops[2], "; ", table_n, " slats at the headboard's centres, ", round((table_x0 - headboard_w/2) * 10) / 10, " from the headboard"));
		cut("50x50", "back legs", 2, table_back_top);
		cut("50x50", "front legs", 2, table_tops[2] - t, "under the top");
		cut("50x50", "tier rails", 2 * table_tiers, table_rail_len);
		cut("200x25", "tier boards", 2 * table_tiers, table_d, str(table_tiers - 1, " front boards notched around the front legs"));
		cut("50x25", "back rails", 2, table_d);
		cut("50x25", "back slats", table_n, table_back_h);
		cut("100x50", "cap", 1, table_d + table_cap_overhang, str("laid flat, outer end cut back ", table_cap_bevel));
	}
	leg_xs = [table_x0, table_x1 - stick];
	mirror([s < 0 ? 1 : 0, 0, 0]) {
		for (x = leg_xs) {
			part(c_stick, [x, table_leg_y, 0], [stick, stick, table_back_top]);
			part(c_stick, [x, table_front_leg_y, 0], [stick, stick, table_tops[2] - t]);
		}
		// slatted back: two rails on the back legs, slats on the rails, a cap on the legs
		for (z = [headboard_bottom, table_back_top - slat_w])
			part(c_post, [table_x0, 0, z], [table_d, slat_t, slat_w]);
		for (i = [0 : table_n - 1])
			part(c_board, [table_x0 + i * koshi_pitch, slat_t, headboard_bottom], [slat_w, slat_t, table_back_h]);
		color(c_post) hull() {
			translate([table_x0, -stick, table_back_top + post_t - 1]) cube([table_d + table_cap_overhang, post_w, 1]);
			translate([table_x0, -stick, table_back_top]) cube([table_d + table_cap_overhang - table_cap_bevel, post_w, 1]);
		}
		// tiers: two boards with a 10mm gap on a pair of rails; the top covers the front legs, the lower
		// tiers' front boards are notched around them
		for (k = [3 - table_tiers : 2]) {
			for (x = leg_xs)
				part(c_stick, [x, table_y0, table_tops[k] - t - stick], [stick, table_rail_len, stick]);
			for (i = [0, 1])
				difference() {
					part(c_board, [table_x0, table_y0 + i * (board_h + 10), table_tops[k] - t], [table_d, board_h, t]);
					if (k < 2)
						for (x = leg_xs) translate([x - 0.5, table_front_leg_y - 0.5, table_tops[k] - t - 1]) cube([stick + 1, stick + 1, t + 2]);
				}
		}
	}
}

module tables() {
	table(-1, cuts = false);
	table(1);
}

module futon() {
	r = mattress_r;
	color(c_mattress) translate([0, 0, deck_top]) hull()
		for (x = [-mattress_w/2 + r, mattress_w/2 - r], y = [r, mattress_l - r])
			translate([x, y, 0]) cylinder(r = r, h = mattress_h, $fn = 48);
}

module bed() {
	if (show_base) base();
	if (show_storage) storage();
	if (show_headboard) headboard();
	if (show_tables) tables();
	if (show_futon) futon();
}

bed();
