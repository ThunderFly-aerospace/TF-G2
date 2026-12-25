//Vyztuzovaci ramecek pylonu
include <../../../parameters.scad>
use <../../888_1012.scad>

    rotate([0, 0, 180])
    	translate([7.5+16-176-5-0.5-7.5, 0, rotor_head_position_z]+[-9.5, 0, 35])
    	rotate([0, -90, 0])
        {
    		part_888_1012();
            translate([0,0,-6.7])
                part_888_1012_bearing_house();
        }
