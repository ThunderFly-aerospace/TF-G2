//@set_slicing_config(../../slicing/default.ini)

// pylon cover
include <../../../parameters.scad>
use <../../888_1008.scad>

// sits in the grooves of 888_1009 and 888_1010
translate([pylon_position[0], 0, pylon_cover_position_z])
    part_888_1008();
