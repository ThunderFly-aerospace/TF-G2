//@set_slicing_config(../../slicing/default.ini)

// tail pipe holder between the side panels, screwed to the last hole of their lower row
include <../../../parameters.scad>
use <../../888_3007.scad>

translate([base_length, 0, tail_pipe_position_z + 10])
    rotate([0, 90, 0]) part_888_3007();
