//@set_slicing_config(../../slicing/default.ini)

// tail pipe
include <../../../parameters.scad>

translate(tail_pipe_origin) rotate([0, -tail_pipe_angle, 0])
    translate([-tail_pipe_overhang, 0, 0]) rotate([0, 90, 0]) difference(){
        cylinder(d=13, h = tail_pipe_length, $fn=$preview? 7:50);
        translate([0, 0, -0.5]) cylinder(d=13-3, h = tail_pipe_length + 1, $fn=$preview? 7:50);
    }
