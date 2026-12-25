//@set_type(solid)

include <../../../parameters.scad>
use <../../../fasteners.scad>


 translate([base_patern*3, base_width/2 + 1.5, base_patern*2.5])
    rotate([-90, 0, 0])
      m3_dome_screw(10);
