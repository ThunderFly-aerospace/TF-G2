//@set_slicing_config(../../slicing/default.ini)

include <../../parameters.scad>
use <../888_2101.scad>


// complete set: FL, FR, RL, RR
for(lean = [1, -1], side = [1, -1])
  translate([-side*20, lean*12, 0])
    rotate([0, 0, side > 0 ? 0 : 180])
      part_888_2101(draft=false, lean=lean, side=side);
