//@set_slicing_config(../../slicing/default.ini)

// pylon cover
include <../../../parameters.scad>
use <../../888_1008.scad>

// sits in the groove of 888_1009; not used in full_assembly.scad
// FIXME: 888_1008 is 140 mm long, only about 124 mm fits between 888_1009 and 888_1010
translate([140+20, 0, 55 + 3 + pylon_pipe_counterbore_bottom - pylon_airfoil_shell_overlap])
    888_1008();
