//@set_slicing_config(../../slicing/default.ini)

// clamp of the tail pipe on the rear mount tube of the skid landing gear
include <../../../parameters.scad>
use <../../888_3008.scad>

translate([skid_rear_position[0], 0, tail_pipe_position_z])
    rotate([0, 90, 0]) part_888_3008();
