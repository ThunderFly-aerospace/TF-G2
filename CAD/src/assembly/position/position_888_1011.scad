//Vyztuzovaci ramecek pylonu
include <../../../parameters.scad>
use <../../888_1011.scad>

    rotate([0, 0, 0])
    	translate([176+7.5+16+5+7.5, 0, rotor_head_position_z]+[-47, 0, 30])
    		rotate([-90, 180, 90]) part_888_1011();
