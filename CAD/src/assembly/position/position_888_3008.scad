//@set_slicing_config(../../slicing/default.ini)

// clamp of the tail pipe below the rear mount tube of the skid landing gear
include <../../../parameters.scad>
use <../../888_3008.scad>

translate(tail_pipe_origin) rotate([0, -tail_pipe_angle, 0])
    translate([tail_pipe_clamp_distance, 0, 0])
        rotate([0, -90, 0]) part_888_3008();
