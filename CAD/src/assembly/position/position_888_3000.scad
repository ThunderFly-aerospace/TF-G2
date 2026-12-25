//@set_slicing_config(../../slicing/default.ini)

//dil pro pripevneni tazneho motoru
include <../../../parameters.scad>
use <../../888_3001.scad>
use <../../888_3002.scad>
use <../../888_3004.scad>
use <../../888_3006.scad>

translate(tail_pipe_origin) rotate([0, -tail_pipe_angle, 0])
translate(tail_position){
    part_888_3001();
    part_888_3002();
    part_888_3004();
}
