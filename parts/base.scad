// Bed base: deck, slats, frame and legs, plus the four storage boxes that slide underneath.
// Dimensions and settings live in source/bed.scad.
use <../source/bed.scad>

with_storage = true;

base();
if (with_storage) storage();
