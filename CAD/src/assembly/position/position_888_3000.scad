//@set_slicing_config(../../slicing/default.ini)

//dil pro pripevneni tazneho motoru
include <../../../parameters.scad>
use <../../888_3001.scad>
use <../../888_3002.scad>
use <../../888_3004.scad>
use <../../888_3006.scad>

// tail pipe hole in 888_3001 is 17 mm below its origin
translate([500+150, 0, tail_pipe_position_z + 17]){
    888_3001();
    888_3002();
    888_3004();
}
