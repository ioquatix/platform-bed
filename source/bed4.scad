// Variant 4: bed3.scad with simpler storage and free-standing side tables. Under the bed: low boxes, two
// per side between the legs, each with a single 200x25 front just off the floor. They're plain boxes
// sliding on the carpet on 50x25 skids, so nothing extra is fixed under the bed (the drawer_mount
// options from bed3 are still here). It's long-term storage: with the side table in place, pull out
// the foot-end box to get the head-end one out past it.
// Side tables: free-standing, on four 50x50 legs (back legs in line with the headboard posts), with
// three tiers - floor, deck height and futon height - and a board in line with the bottom headboard
// board.
// No panel across the foot.
//
// Base design (from bed2.scad): the mattress sits directly on top of a thin, floating deck.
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
deck_bottom = 440;            // underside of the flat boards / slats -> 350 clear under the 100x50 frame,
                              // deck top 459, futon top 609

/* [Slats] */
slats = 20;                   // number of slats, spread evenly between the flat head and foot boards
slat_target_centres = 100;    // used when slats = 0: pick a count giving roughly these centres

/* [Headboard] */
headboard_style = "boards";   // "boards": three 200x25 boards across the posts
                              // "koshi":  Japanese - close vertical 50x25 slats (like a machiya lattice)
                              //           on two rails, under a 100x50 top cap that overhangs the ends
                              //           with angled end cuts (after a torii's kasagi)
koshi_gap = 21;               // target gap between the vertical slats (half a slat)
cap_overhang = 100;           // how far the top cap runs past the slats at each end
cap_bevel = 30;               // end cuts: the top of the cap is this much longer than the bottom, each end
headboard_boards = 3;
headboard_clearance = 150;    // gap from the top of the deck to the bottom of the headboard boards
headboard_gap = 10;

/* [Legs] */
side_mid_legs = false;        // extra legs halfway along each side (not needed structurally)
centre_end_legs = false;      // extra legs under the ends of the spine (its ends sit on the head/foot rims)

/* [Drawers] */
drawer_mount = "sleds";       // "sleds":   square open sleds - a ply base on two 50x25 skids with a 200x25
                              //            front, sides and back - sliding on the carpet. All the same size; each faces
                              //            whichever way suits its spot: two out the sides, two out the foot
                              // "boxes":   plain boxes sliding on the carpet on 50x25 skids (glide tape
                              //            underneath); no rails or slides, so the underside stays clean.
                              //            The centre leg is the stop when they're pushed in
                              // "panels":  slides on three full-width 200x25 boards on edge (head, middle,
                              //            foot), fixed to the legs
                              // "carcass": slides inside a floor-standing ply carcass per side
                              // "castors": drawer boxes on castors, straight on the floor
sled_size = 700;              // sled width (front); 0 = as wide as fits two side by side between the foot legs
sled_depth = 638;             // sled depth, front to back; 0 = width less a leg
sled_base_gap = 0.5;          // fitting clearance around the ply base, each side
sled_side_shift = 50;         // move the side sleds this much further towards the foot
drawer_front_boards = 1;      // fronts are this many 200x25 boards edge-glued (1 -> 190mm tall)
drawer_floor_gap = 20;        // gap under the fronts
drawer_box_h = 160;
// slides + carcass
slide_len = 700;              // full-extension side-mount slides, rated 45kg+
slide_t = 12.7;               // standard side clearance per slide
carcass_t = 18;               // ply
carcass_h = 200;              // kept just under the top of the drawer fronts so they hide it
carcass_d = 715;
carcass_end_gap = 5;          // clearance to the legs at each end
stretcher_w = 80;             // flat ply strips along the top, front and back, keep the carcass square
// castors
drawer_depth = 720;           // overall, including the 19mm front
castor_h = 25;
show_foot_panel = false;      // optional panel across the foot (same height as the drawer fronts)

/* [Bedside cabinets] */
show_bedside = true;          // free-standing side tables at the head end (below)
bedside_d = 380;              // out from the bed
bedside_spacer_t = 62.5;      // side table's distance out from the side rim: leaves a 10mm shadow gap to
                              // the futon and to the end of the headboard boards
bedside_backrest = true;      // one headboard-style board across the back legs, in line with the headboard
bedside_floor = true;         // a third tier just above the floor, between the legs
stick = 45;                   // 50x50 framing for the bedside units (dressed)
show_cabinets = false;        // the older wall-hung cabinets
cabinet_bottom = 210;         // wall-hung; the bed drawers slide out underneath
cabinet_w = 450;
cabinet_side_gap = 30;
cabinet_back_t = 6;
cabinet_drawer_open = 0;

/* [Display] */
show_mattress = true;
show_drawers = true;
show_slats = true;
show_deck = true;
show_frame = true;            // bearers, rims, aprons and legs
show_headboard = true;
drawer_open = 0;              // how far the left-hand drawers are pulled out (mm)
foot_open = 0;                // how far the foot-end sleds are pulled out (mm)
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
// the drawers split halfway between the head and foot legs. With full-width rail boards, the middle board
// runs along that line, so the centre leg sits just to its head side and the board screws flat to it;
// otherwise the centre leg is centred on the line.
drawer_split_y = (head_leg_y + leg_w + foot_leg_y) / 2;
centre_mid_y = (show_drawers && drawer_mount == "panels") ? drawer_split_y - board_t/2 - leg_w : mid_y;
centre_leg_ys = centre_end_legs ? [head_leg_y + post_t, centre_mid_y, L - leg_inset - leg_w] : [centre_mid_y];

slat_len = W - 2 * board_h;
slat_zone = L - 2 * board_h;
slat_count = slats > 0 ? slats : round((slat_zone - (slat_target_centres - slat_w)) / slat_target_centres);
slat_gap = (slat_zone - slat_count * slat_w) / (slat_count + 1);

headboard_bottom = deck_top + headboard_clearance;
headboard_panel_h = headboard_boards * board_h + (headboard_boards - 1) * headboard_gap;
headboard_top = headboard_bottom + headboard_panel_h;
headboard_w = max(W, mattress_w);

// two drawers per side: one per opening, or side by side in the single long opening
drawer_front_x = W/2 - leg_inset;       // drawer fronts flush with the outer face of the legs
drawer_front_h = drawer_front_boards * board_h;
front_gap = 3;
drawer_top_gap = 31;                               // between the top of the drawer fronts and the rim
drawer_slides = drawer_mount == "panels" || drawer_mount == "carcass";
use_boxes = drawer_mount == "boxes";
use_sleds = drawer_mount == "sleds";
use_carcass = drawer_mount == "carcass";
use_panels = drawer_mount == "panels";
// castors
drawer_box_w = side_mid_legs ? opening - 20 : (opening - 30) / 2;
// slides: one carcass per side, filling the opening between the head and foot legs, two bays
carcass_len = opening - 2 * carcass_end_gap;
carcass_y0 = head_leg_y + leg_w + carcass_end_gap;
carcass_front_x = drawer_front_x - t - 2;          // just behind the drawer fronts, which overlay it
bay_w = (carcass_len - 3 * carcass_t) / 2;
slide_box_w = bay_w - 2 * slide_t;
slide_box_z = carcass_t + 10;
slide_front_w = (carcass_len - front_gap) / 2;     // overlay fronts, one per bay
// rail boards: three full-width 200x25 on edge standing on the floor, from one side's drawer fronts to
// the other's: against the head legs, along the drawer split (against the centre leg), against the foot legs
panel_len = 2 * carcass_front_x;
panel_ys = [head_leg_y + leg_w, drawer_split_y - t/2, foot_leg_y - t];
panel_bay_y = [for (i = [0, 1]) panel_ys[i] + t];
panel_bay_w = panel_ys[1] - panel_ys[0] - t;
panel_box_w = panel_bay_w - 2 * slide_t;
rail_z = drawer_floor_gap;                         // rail boards line up with the drawer fronts, off the floor
panel_box_z = rail_z + slat_t + 2;                 // just above the bottom battens
panel_front_w = (opening - 3 * front_gap) / 2;
// sliding boxes: same fronts, a ply box behind each, on two 50x25 skids, reaching back to the centre leg
sled_front_w = panel_front_w;
// square sleds: the size is set by the foot opening (two side by side between the foot legs)
sq_size = sled_size > 0 ? sled_size : floor((2 * leg_x0 - 3 * front_gap) / 2);
sq_base_t = 12;                                    // ply base (two 599 deep fit across a 1200 sheet)
sq_depth = sled_depth > 0 ? sled_depth : sq_size - leg_w;
sq_inset = leg_w;                                  // foot sleds: fronts line up with the inner faces of the foot legs
sq_foot_front_y = L - leg_inset;                   // foot sleds: fronts flush with the foot face of the foot legs
// layout: [where, index]. "side" sleds come out the sides at the head end, "foot" sleds out the foot
// side sleds start just past the side tables, so they pull straight out without hitting them
sq_side_y0 = (show_bedside ? 2 * board_h + headboard_gap + 10 : head_leg_y + leg_w + front_gap) + sled_side_shift;
sq_z0 = slat_t;                                    // front, sides and back (all 200x25 on edge) sit on the skids
assert(!use_sleds || sq_z0 + board_h <= bearer_bottom - 10, "Sleds won't clear the rim");
// One line for all four: the side sleds' fronts line up with the outer sides of the foot sleds.
// Placed to split the slack evenly between the foot legs and the centre leg.
// Never closer than 4 mm to the middle, so the foot sleds stay 8 mm apart.
sq_line_x = max(round((leg_x0 + sq_depth + leg_w / 2) / 2), sq_size + 4);
sq_foot_xs = [-sq_line_x, sq_line_x - sq_size];
assert(!use_sleds || sq_line_x <= leg_x0 - 5, "Foot sleds rub the foot legs");
assert(!use_sleds || sq_line_x - sq_size >= front_gap / 2, "Foot sleds overlap each other");
assert(!use_sleds || 2 * sq_size + 3 * front_gap <= 2 * leg_x0, "Foot sleds don't fit between the foot legs");
assert(!use_sleds || sq_line_x - sq_depth >= leg_w / 2 + 5, "Side sleds hit the centre leg");
assert(!use_sleds || sq_side_y0 + sq_size + 10 <= sq_foot_front_y - sq_inset - sq_depth, "Side sleds overlap the foot sleds");
assert(!use_sleds || sq_foot_front_y - sq_inset - sq_depth >= mid_y + leg_w + 5, "Foot sleds hit the centre leg");
sled_box_w = sled_front_w - 10;                    // a little narrower than the front
sled_box_d = drawer_front_x - t - leg_w/2 - 3;     // body depth: pushed fully in, it stops on the centre leg
sled_box_z = slat_t;                               // body sits on the skids
sled_box_h = drawer_floor_gap + drawer_front_h - 5 - sled_box_z;   // just under the top of the front
box_h_limit = (use_boxes || use_sleds) ? 1e9
            : use_panels ? rail_z + board_h - panel_box_z - 5
            : use_carcass ? carcass_h - carcass_t - slide_box_z - 5
            : bearer_bottom - 10 - castor_h;
assert(drawer_box_h <= box_h_limit, "Drawer boxes too tall");
assert(!use_carcass || carcass_h <= bearer_bottom - 10, "Carcass won't clear the rim");
assert(!use_carcass || drawer_floor_gap + drawer_front_h >= carcass_h, "Drawer fronts don't hide the carcass");
assert(!use_panels || drawer_floor_gap + drawer_front_h >= rail_z + board_h, "Drawer fronts don't hide the rail boards");
assert(!use_panels || carcass_front_x - slide_len > leg_w/2 + 5, "Drawers would hit the centre leg");
assert(!use_panels || abs(panel_ys[2] - panel_ys[1] - t - panel_bay_w) < 0.01, "Bays aren't equal - centre leg isn't centred");
assert(!use_carcass || carcass_front_x - carcass_d > leg_w/2 + 10, "Carcass too deep - it hits the centre leg");
assert(!use_carcass || carcass_d >= slide_len + 5, "Carcass too shallow for the slides");
front_w = use_sleds ? sq_size : use_boxes ? sled_front_w : use_panels ? panel_front_w : use_carcass ? slide_front_w : drawer_box_w;
assert(drawer_floor_gap + drawer_front_h <= bearer_bottom - drawer_top_gap, "Drawer fronts won't clear the rim");
if (show_drawers && drawer_floor_gap + drawer_front_h < bearer_bottom - drawer_top_gap - 1)
	echo(str("Note: ", bearer_bottom - drawer_floor_gap - drawer_front_h, " mm of open space above the drawer fronts; deck_bottom = ", drawer_floor_gap + drawer_front_h + drawer_top_gap + post_w, " closes it"));
assert(!show_cabinets || drawer_floor_gap + drawer_front_h <= cabinet_bottom - 10, "Drawers won't clear the bedside cabinets");
assert(drawer_slides || drawer_front_x - drawer_depth > leg_w/2 + 10, "Drawers too deep - they hit the centre legs");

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
// Board style: the middle post runs down to the floor too, and bolts through the middle of the head
// apron, so it stiffens the headboard and props the apron where the spine lands on it. The koshi style
// has no middle post.
koshi = headboard_style == "koshi";
koshi_post_top = headboard_top - post_t;                // posts stop under the cap
koshi_n = round((headboard_w + koshi_gap) / (slat_w + koshi_gap));
koshi_pitch = (headboard_w - slat_w) / (koshi_n - 1);
cap_len = headboard_w + 2 * cap_overhang;

module headboard() {
	translate([0, -explode, 0]) {
		post_top = koshi ? koshi_post_top : headboard_top;
		if (koshi) {
			// two 50x25 rails across the front of the posts, one at each end of the slats
			for (z = [headboard_bottom, koshi_post_top - slat_w])
				part(c_post, [-headboard_w/2, 0, z], [headboard_w, slat_t, slat_w]);
			// vertical slats on the rails, spread so the end ones finish flush with the rail ends
			for (i = [0 : koshi_n - 1])
				part(c_board, [-headboard_w/2 + i * koshi_pitch, slat_t, headboard_bottom], [slat_w, slat_t, koshi_post_top - headboard_bottom]);
			// top cap: 100x50 laid flat on the posts, overhanging the ends, with angled end cuts
			color(c_post) hull() {
				translate([-cap_len/2, -post_t, headboard_top - 1]) cube([cap_len, post_w, 1]);
				translate([-cap_len/2 + cap_bevel, -post_t, koshi_post_top]) cube([cap_len - 2 * cap_bevel, post_w, 1]);
			}
		} else {
			for (i = [0 : headboard_boards - 1])
				part(c_board, [-headboard_w/2, 0, headboard_bottom + i * (board_h + headboard_gap)], [headboard_w, t, board_h]);
		}
		// posts line up with the head legs
		for (s = [-1, 1])
			part(c_post, [s > 0 ? leg_x0 : -leg_x0 - leg_w, -post_t, 0], [leg_w, post_t, post_top]);
		// middle post (board style only): floor to top, bolted through the head apron
		if (!koshi) part(c_post, [-post_w/2, -post_t, 0], [post_w, post_t, post_top]);
	}
}

// bolts: outer posts into the head legs, middle post through the head apron
module headboard_bolts() {
	for (s = [-1, 1]) for (z = [deck_bottom - 200, deck_bottom - 70])
		color("silver") translate([s * (leg_x0 + leg_w/2), -post_t - 15 - explode, z])
			rotate([-90, 0, 0]) cylinder(d = 10, h = post_t + leg_w + 10, $fn = 16);
	if (!koshi) for (z = middle_bolt_zs)
		color("silver") translate([0, -post_t - 15 - explode, z])
			rotate([-90, 0, 0]) cylinder(d = 10, h = 2 * post_t + 25, $fn = 16);
}
middle_bolt_zs = [bearer_bottom + 25, deck_bottom - 25];

// ---------------------------------------------------------------- drawers
// boxes on castors between the legs; fronts flush with the outer face of the legs, set back under the rim
module drawer(s, i) {
	box_y = side_mid_legs ? (i == 0 ? head_leg_y + leg_w : mid_y + leg_w) + 10
	                      : head_leg_y + leg_w + 10 + i * (drawer_box_w + 10);
	pull = (s < 0) ? drawer_open : 0;
	translate([s * pull, 0, 0]) mirror([s < 0 ? 1 : 0, 0, 0]) {
		part(c_box, [drawer_front_x - drawer_depth, box_y, castor_h], [drawer_depth - t, drawer_box_w, drawer_box_h]);
		for (b = [0 : drawer_front_boards - 1])
			part(c_front, [drawer_front_x - t, box_y, drawer_floor_gap + b * board_h], [t, drawer_box_w, board_h]);
	}
}

// drawers on slides: overlay fronts flush with the legs, boxes running on slides inside the carcass
module slide_drawer(s, i) {
	pull = (s < 0) ? drawer_open : 0;
	bay_y = carcass_y0 + carcass_t + i * (bay_w + carcass_t);
	translate([s * pull, 0, 0]) mirror([s < 0 ? 1 : 0, 0, 0]) {
		for (b = [0 : drawer_front_boards - 1])
			part(c_front, [drawer_front_x - t, carcass_y0 + i * (slide_front_w + front_gap), drawer_floor_gap + b * board_h], [t, slide_front_w, board_h]);
		part(c_box, [carcass_front_x - slide_len, bay_y + slide_t, slide_box_z], [slide_len, slide_box_w, drawer_box_h]);
	}
}

// floor-standing ply carcass: base, three uprights (ends + middle), flat stretchers front and back on top.
// No top or back - the bed is above it. Slides under the bed as one piece; independent of the frame.
module carcass(s) {
	c_slide = [0.62, 0.64, 0.68];
	x0 = carcass_front_x - carcass_d;
	mirror([s < 0 ? 1 : 0, 0, 0]) {
		// base stops short at the front so its edge doesn't show under the drawer fronts
		part(c_ply, [x0, carcass_y0, 0], [carcass_d - 20, carcass_len, carcass_t]);
		for (j = [0 : 2])
			part(c_ply, [x0, carcass_y0 + j * (bay_w + carcass_t), carcass_t], [carcass_d, carcass_t, carcass_h - 2 * carcass_t]);
		for (x = [x0, carcass_front_x - stretcher_w])
			part(c_ply, [x, carcass_y0, carcass_h - carcass_t], [stretcher_w, carcass_len, carcass_t]);
		// slides (fixed halves) on the inside faces of the uprights
		for (i = [0, 1]) for (k = [0, 1]) {
			bay_y = carcass_y0 + carcass_t + i * (bay_w + carcass_t);
			part(c_slide, [carcass_front_x - slide_len, bay_y + k * (bay_w - slide_t), slide_box_z + drawer_box_h/2 - 22], [slide_len, slide_t, 45]);
		}
	}
}

// rail boards: three full-width 200x25 boards on edge, lifted off the floor to line up with the drawer
// fronts. They hang off the legs: the head and foot ones screw to the legs at both ends; the middle one
// screws flat to the centre leg. On each side, short 50x25 battens along their bottom edges between them
// keep the ends of the middle board in line (nothing over the top, so the drawers get the full height).
module rail_boards() {
	for (y = panel_ys)
		part(c_board, [-carcass_front_x, y, rail_z], [panel_len, t, board_h]);
}

module rail_panels(s) {
	c_slide = [0.62, 0.64, 0.68];
	mirror([s < 0 ? 1 : 0, 0, 0]) {
		for (i = [0, 1]) {
			part(c_slat, [carcass_front_x - slat_w, panel_bay_y[i], rail_z], [slat_w, panel_bay_w, slat_t]);
			for (k = [0, 1])
				part(c_slide, [carcass_front_x - slide_len, panel_bay_y[i] + k * (panel_bay_w - slide_t), panel_box_z + drawer_box_h/2 - 22], [slide_len, slide_t, 45]);
		}
	}
}

module panel_drawer(s, i) {
	pull = (s < 0) ? drawer_open : 0;
	translate([s * pull, 0, 0]) mirror([s < 0 ? 1 : 0, 0, 0]) {
		for (b = [0 : drawer_front_boards - 1])
			part(c_front, [drawer_front_x - t, head_leg_y + leg_w + front_gap + i * (panel_front_w + front_gap), drawer_floor_gap + b * board_h], [t, panel_front_w, board_h]);
		part(c_box, [carcass_front_x - slide_len, panel_bay_y[i] + slide_t, panel_box_z], [slide_len, panel_box_w, drawer_box_h]);
	}
}

// sliding boxes: a 200x25 front on a plain ply box, on two 50x25 skids (with glide tape) that run in the
// direction it slides. Nothing fixed under the bed; pushed fully in, the box backs stop on the centre leg.
module sled_drawer(s, i) {
	pull = (s < 0) ? drawer_open : 0;
	y0 = head_leg_y + leg_w + front_gap + i * (sled_front_w + front_gap);
	by = y0 + (sled_front_w - sled_box_w) / 2;
	bx = drawer_front_x - t - sled_box_d;
	translate([s * pull, 0, 0]) mirror([s < 0 ? 1 : 0, 0, 0]) {
		for (b = [0 : drawer_front_boards - 1])
			part(c_front, [drawer_front_x - t, y0, drawer_floor_gap + b * board_h], [t, sled_front_w, board_h]);
		part(c_box, [bx, by, sled_box_z], [sled_box_d, sled_box_w, sled_box_h]);
		for (y = [by + 20, by + sled_box_w - 20 - slat_w])
			part(c_slat, [bx, y, 0], [sled_box_d - 10, slat_w, slat_t]);   // stop short of the front, in the shadow
	}
}

// square sled in its own frame: front face at u = 0 facing +u, body back to u = -size, v from 0 to size
// All four walls are 200x25 on edge, the same boards as everywhere else: the front runs the full width,
// the sides butt in behind it, the back fits between the sides. A ply base sits inside, on the skids.
module sled(pull) {
	S = sq_size;
	D = sq_depth;
	translate([pull, 0, 0]) {
		part(c_front, [-t, 0, sq_z0], [t, S, board_h]);
		for (v = [0, S - t])
			part(c_front, [-D, v, sq_z0], [D - t, t, board_h]);
		part(c_front, [-D, t, sq_z0], [t, S - 2 * t, board_h]);
		part(c_ply, [-D + t + sled_base_gap, t + sled_base_gap, sq_z0], [D - 2 * t - 2 * sled_base_gap, S - 2 * t - 2 * sled_base_gap, sq_base_t]);
		// skids under the sides, running the full depth so the front, sides and back all screw down into them
		for (v = [0, S - slat_w])
			part(c_slat, [-D, v, 0], [D, slat_w, slat_t]);
	}
}

module sleds() {
	// out the sides, just past the side tables (the left one pulls out with drawer_open)
	for (s = [-1, 1])
		mirror([s < 0 ? 1 : 0, 0, 0]) translate([sq_line_x, sq_side_y0, 0]) sled(s < 0 ? drawer_open : 0);
	// foot end: out the foot, between the foot legs
	for (x = sq_foot_xs)
		translate([x + sq_size, sq_foot_front_y - sq_inset, 0]) rotate([0, 0, 90]) sled(foot_open);
}

module drawers() {
	if (use_sleds) sleds();
	else for (s = [-1, 1]) {
		if (use_boxes) for (i = [0, 1]) sled_drawer(s, i);
		else if (use_panels) { if (s > 0) rail_boards(); rail_panels(s); for (i = [0, 1]) panel_drawer(s, i); }
		else if (use_carcass) { carcass(s); for (i = [0, 1]) slide_drawer(s, i); }
		else for (i = [0, 1]) drawer(s, i);
	}
}

// foot panel: same boards and height as the drawer fronts, screwed to the foot face of the foot legs,
// under the foot apron and as wide as it
module foot_panel() {
	for (b = [0 : drawer_front_boards - 1])
		part(c_front, [-W/2 + rim_inset, L - leg_inset, drawer_floor_gap + b * board_h], [W - 2 * rim_inset, t, board_h]);
}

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

// ---------------------------------------------------------------- side tables
// A free-standing side table beside the head of the bed (not attached to it), in the style of the
// headboard:
//   - four 50x50 legs: the back ones against the wall, in line with the headboard posts (and carrying on
//     up to take one board in line with the bottom headboard board); the front ones under the top, which
//     overlaps them
//   - between the legs, three tiers of two 200x25 boards with a 10mm shadow gap, each sitting on a pair
//     of 50x50 rails screwed between the front and back legs:
//       floor tier: just off the floor
//       lower tier: top level with the top of the bed base (the deck)
//       upper tier: top level with the futon (and the bottom of the headboard boards)
// With the table in place, the head-end storage box comes out past the foot-end one.
bedside_x0 = W/2 - rim_inset + bedside_spacer_t;  // bed-side face of the table
bedside_x1 = bedside_x0 + bedside_d;
bedside_leg_y = -stick;                            // back legs against the wall, in line with the headboard posts
bedside_y0 = bedside_leg_y + stick;                // tiers start at the front faces of the back legs
bedside_w = 2 * board_h + headboard_gap;           // along the bed: two boards + gap
bedside_front_leg_y = bedside_y0 + bedside_w - stick;   // front legs: under the front edge of the top
bedside_floor_top = drawer_floor_gap + stick + t;  // floor tier rails: same gap off the floor as the box fronts
bedside_tops = [bedside_floor_top, deck_top, deck_top + mattress_h];   // floor, deck, futon
bedside_leg_top = bedside_backrest ? headboard_bottom + board_h : bedside_tops[2];
// koshi style: the backrest is a short run of the headboard's slats under a smaller version of its cap,
// which overhangs the outer end only (the inner end stops short of the headboard)
side_koshi_n = round((bedside_d + koshi_gap) / (slat_w + koshi_gap));
side_koshi_pitch = (bedside_d - slat_w) / (side_koshi_n - 1);
side_cap_overhang = 40;
side_cap_bevel = 15;
assert(!show_bedside || bedside_x0 >= mattress_w/2 + 5, "Side table hits the futon - increase bedside_spacer_t");

module bedside(s) {
	c_stick = [0.66, 0.50, 0.33];
	leg_xs = [bedside_x0, bedside_x1 - stick];         // flush with the sides of the table
	mirror([s < 0 ? 1 : 0, 0, 0]) {
		// legs: back ones up to the top of the backrest board, front ones up to the underside of the top
		for (x = leg_xs) {
			part(c_stick, [x, bedside_leg_y, 0], [stick, stick, bedside_leg_top]);
			part(c_stick, [x, bedside_front_leg_y, 0], [stick, stick, bedside_tops[2] - t]);
		}
		// backrest: one board on the front of the back legs, in line with the bottom headboard board
		if (bedside_backrest && !koshi)
			part(c_board, [bedside_x0, 0, headboard_bottom], [bedside_d, t, board_h]);
		// koshi backrest: two rails on the back legs, slats on the rails, a cap on the legs
		if (bedside_backrest && koshi) {
			for (z = [headboard_bottom, bedside_leg_top - slat_w])
				part(c_post, [bedside_x0, 0, z], [bedside_d, slat_t, slat_w]);
			for (i = [0 : side_koshi_n - 1])
				part(c_board, [bedside_x0 + i * side_koshi_pitch, slat_t, headboard_bottom], [slat_w, slat_t, bedside_leg_top - headboard_bottom]);
			color(c_post) hull() {
				translate([bedside_x0, -stick, bedside_leg_top + post_t - 1]) cube([bedside_d + side_cap_overhang, post_w, 1]);
				translate([bedside_x0, -stick, bedside_leg_top]) cube([bedside_d + side_cap_overhang - side_cap_bevel, post_w, 1]);
			}
		}
		// tiers: two full-width boards with a shadow gap, on a pair of rails between the front and back legs.
		// The top covers the front legs; the lower boards are notched around them.
		for (k = [0 : 2])
			if (k > 0 || bedside_floor) {
				for (x = leg_xs)
					part(c_stick, [x, bedside_y0, bedside_tops[k] - t - stick], [stick, bedside_front_leg_y - bedside_y0, stick]);
				for (i = [0, 1])
					difference() {
						part(c_board, [bedside_x0, bedside_y0 + i * (board_h + headboard_gap), bedside_tops[k] - t], [bedside_d, board_h, t]);
						if (k < 2)
							for (x = leg_xs) translate([x - 0.5, bedside_front_leg_y - 0.5, bedside_tops[k] - t - 1]) cube([stick + 1, stick + 1, t + 2]);
					}
			}
	}
}

module bedsides() { for (s = [-1, 1]) bedside(s); }

// ---------------------------------------------------------------- assembly
if (show_deck) deck_frame();
if (show_slats) slats();
if (show_frame) { bearers(); rim(); legs(); }
if (show_headboard) { headboard(); headboard_bolts(); }
if (show_drawers) drawers();
if (show_foot_panel) foot_panel();
if (show_cabinets) cabinets();
if (show_bedside) bedsides();
if (show_mattress) mattress();

// ---------------------------------------------------------------- cut list
echo(str("Deck ", W, " x ", L, " under a ", mattress_w, " x ", mattress_l, " mattress (", -overhang, " mm reveal at sides + foot), headboard adds ", post_t, " behind"));
echo(str("Deck top ", deck_top, ", mattress top ", deck_top + mattress_h, ", headboard boards ", headboard_bottom, "-", headboard_top));
echo(str("From the deck edge: rim set back ", rim_inset, ", legs set back ", leg_inset, " (", leg_inset - overhang, " from the mattress edge) at the sides + foot"));
echo(str("Drawer opening", side_mid_legs ? "s " : " (one per side) ", opening, " mm; slats ", slat_count, " with ", slat_gap, " mm gaps (centres ", slat_w + slat_gap, ")"));
echo("--- 200x25 ---");
echo(str("Flat side boards       2 x ", L));
echo(str("Flat head/foot boards  2 x ", W - 2 * board_h));
if (koshi) {
	echo(str("--- Koshi headboard: ", koshi_n, " slats at ", round(koshi_pitch * 10) / 10, " centres (", round((koshi_pitch - slat_w) * 10) / 10, " gaps)"));
	echo(str("50x25 slats            ", koshi_n, " x ", koshi_post_top - headboard_bottom));
	echo(str("50x25 rails            2 x ", headboard_w));
	echo(str("100x50 top cap         1 x ", cap_len, " (laid flat, ends cut back ", cap_bevel, " at the bottom)"));
} else
	echo(str("Headboard boards       ", headboard_boards, " x ", headboard_w));
echo(str("Drawer fronts          ", 4 * drawer_front_boards, " x ", front_w, " (", drawer_front_boards, " per drawer", drawer_front_boards > 1 ? str(", edge-glued -> ", drawer_front_h, " tall") : "", ")"));
if (show_foot_panel) echo(str("Foot panel             ", drawer_front_boards, " x ", W - 2 * rim_inset, " (edge-glued -> ", drawer_front_h, " tall)"));
echo("--- 100x100 ---");
echo(str("Outer legs             ", 2 * len(side_leg_ys), " x ", deck_bottom, side_mid_legs ? " (2 head, 2 mid, 2 foot)" : " (2 head, 2 foot)"));
echo(str("Centre legs            ", len(centre_leg_ys), " x ", deck_bottom, " (slot ", post_t, " wide x ", post_w, " deep in the top for the spine)"));
echo("--- 100x50 ---");
echo(str("Side bearers + spine   3 x ", foot_apron_y - head_apron_y - post_t));
echo(str("Side rims              2 x ", L - leg_inset));
echo(str("Foot apron             1 x ", W - 2 * rim_inset));
echo(str("Head apron             1 x ", 2 * leg_x0));
echo(str("Headboard posts        2 x ", koshi ? koshi_post_top : headboard_top));
if (!koshi) echo(str("Headboard middle post  1 x ", headboard_top, " (floor to top, bolted through the head apron)"));
echo("--- 50x25 ---");
echo(str("Slats                  ", slat_count, " x ", slat_len));
if (use_sleds) {
	echo(str("--- Sleds: 4 x ", sq_size, " wide x ", sq_depth, " deep; side fronts in line with the foot sleds' outer sides, ", leg_x0 - sq_line_x, " mm inside the legs (two out the sides, clear of the side tables, two out the foot); about ", round((sq_size - 2 * t) * (sq_depth - 2 * t) * (board_h - sq_base_t) / 1e6), " L each"));
	echo(str("200x25 fronts          4 x ", sq_size));
	echo(str("200x25 sides           8 x ", sq_depth - t, " (on edge)"));
	echo(str("200x25 backs           4 x ", sq_size - 2 * t, " (on edge)"));
	echo(str(sq_base_t, "mm ply bases          4 x ", sq_size - 2 * t - 2 * sled_base_gap, " x ", sq_depth - 2 * t - 2 * sled_base_gap, " (inside the box: ", sq_size - 2 * t, " x ", sq_depth - 2 * t, ")"));
	echo(str("50x25 skids            8 x ", sq_depth, " (full depth, front to back; with UHMW / glide tape)"));
} else if (use_boxes) {
	echo(str("--- Sliding boxes: 4 x ", sled_box_w, " W x ", sled_box_d, " D x ", sled_box_h, " H (12mm ply), about ", round(sled_box_w * sled_box_d * sled_box_h / 1e6), " L each"));
	echo(str("50x25 skids            8 x ", sled_box_d - 10, " (two under each box, with UHMW / glide tape)"));
} else if (use_panels) {
	echo(str("--- Drawers on slides: 4 boxes ", panel_box_w, " W x ", slide_len, " D x ", drawer_box_h, " H; 4 pairs of ", slide_len, "mm full-extension side-mount slides (45kg+)"));
	echo(str("200x25 rail boards     3 x ", panel_len, " (on edge, full width: head legs, centre leg, foot legs)"));
	echo(str("50x25 bottom battens   4 x ", panel_bay_w));
} else if (use_carcass) {
	echo(str("--- Drawers on slides: 4 boxes ", slide_box_w, " W x ", slide_len, " D x ", drawer_box_h, " H; 4 pairs of ", slide_len, "mm full-extension side-mount slides (45kg+)"));
	echo(str("--- Carcasses (x2, ", carcass_t, "mm ply): each ", carcass_len, " L x ", carcass_d, " D x ", carcass_h, " H"));
	echo(str("Base                   2 x ", carcass_len, " x ", carcass_d - 20));
	echo(str("Uprights               6 x ", carcass_d, " x ", carcass_h - 2 * carcass_t));
	echo(str("Top stretchers         4 x ", carcass_len, " x ", stretcher_w));
} else
	echo(str("--- Drawer boxes: 4 x ", drawer_box_w, " W x ", drawer_depth, " D x ", drawer_box_h, " H on ", castor_h, "mm castors"));
if (show_bedside) {
	echo(str("--- Side tables (x2, free-standing): each ", bedside_d, " x ", bedside_w + stick, " (top ", bedside_d, " x ", bedside_w, "), tiers at ", bedside_tops[0], ", ", bedside_tops[1], " and ", bedside_tops[2]));
	echo(str("50x50 back legs        4 x ", bedside_leg_top));
	echo(str("50x50 front legs       4 x ", bedside_tops[2] - t, " (the top overlaps them)"));
	echo(str("50x50 rails            ", bedside_floor ? 12 : 8, " x ", bedside_front_leg_y - bedside_y0, " (a pair under each tier)"));
	echo(str("200x25 tier boards     ", bedside_floor ? 12 : 8, " x ", bedside_d, bedside_floor ? " (the 4 front boards of the floor and lower tiers notched around the front legs)" : ""));
	if (bedside_backrest && !koshi) echo(str("200x25 backrest        2 x ", bedside_d, " (in line with the bottom headboard board, ", headboard_bottom, "-", headboard_bottom + board_h, ")"));
	if (bedside_backrest && koshi) {
		echo(str("50x25 backrest slats   ", 2 * side_koshi_n, " x ", bedside_leg_top - headboard_bottom, " (", side_koshi_n, " per table)"));
		echo(str("50x25 backrest rails   4 x ", bedside_d));
		echo(str("100x50 backrest caps   2 x ", bedside_d + side_cap_overhang, " (laid flat, outer end cut back ", side_cap_bevel, ")"));
	}
	echo(str("Clear between tiers: ", bedside_tops[1] - t - bedside_tops[0], " floor to lower (", bedside_tops[1] - t - stick - bedside_tops[0], " under the rails), ", bedside_tops[2] - t - bedside_tops[1], " lower to upper (", bedside_tops[2] - t - stick - bedside_tops[1], " under the rails)"));
}
if (show_cabinets) {
	echo(str("--- Bedside cabinets (x2): each ", cabinet_w, " W x ", cabinet_d + t, " D, hung ", cabinet_bottom, "-", cabinet_top));
	echo(str("200x25 sides           8 x ", cabinet_top - cabinet_bottom, " (edge-glued pairs)"));
	echo(str("200x25 top/shelf/base  12 x ", cabinet_inner_w, " (edge-glued pairs)"));
	echo(str("200x25 drawer fronts   2 x ", cabinet_w));
	echo(str("200x25 French cleats   2 x ", cabinet_inner_w));
}
