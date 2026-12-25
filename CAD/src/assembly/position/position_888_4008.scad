include <../../../parameters.scad>
use <../../888_4008.scad>

rotate([0, 0, 180])
    	translate([7.5+16-176-5-0.5-7.5, 0, rotor_head_position_z]+[-9.5, 0, 35])
translate([0,0,25.85+4.5])
rotate([180,0,0])
    part_888_4008();
