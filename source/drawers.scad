// Just the drawers from bed3.scad: the rail boards, battens, slides, drawer boxes and fronts.
// Everything comes from bed3.scad, so changes there show up here.
// (OpenSCAD will warn that these settings override bed3.scad's - that's expected.)

include <bed3.scad>

show_deck = false;
show_slats = false;
show_mattress = false;
show_frame = false;           // set true to see them in place between the legs
show_headboard = false;
show_bedside = false;
show_cabinets = false;
show_drawers = true;
drawer_open = 0;              // e.g. 700 to pull the left-hand drawers out
