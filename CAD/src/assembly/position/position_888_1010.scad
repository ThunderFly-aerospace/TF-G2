//Vyztuzovaci ramecek pylonu
include <../../../parameters.scad>
use <../../888_1010.scad>

    rotate([0, 0, 180])
    	translate([-160, 0, rotor_head_position_z])
    		part_888_1010();
