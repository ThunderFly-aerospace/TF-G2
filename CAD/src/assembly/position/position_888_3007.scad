//@set_slicing_config(../../slicing/default.ini)

// front tail pipe holder below the fuselage, screwed between the side panels behind the battery case
include <../../../parameters.scad>
use <../../888_3007.scad>

translate(tail_pipe_origin) rotate([0, -tail_pipe_angle, 0])
    translate([0, 0, tail_pipe_front_offset])
        rotate([0, 90, 0]) part_888_3007();
