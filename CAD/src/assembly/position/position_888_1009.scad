//Vyztuzovaci ramecek pylonu
include <../../../parameters.scad>
use <../../888_1009.scad>

    translate(pylon_position)
        //rotate([0, 0, 180])
    //        translate([0, 0, -pylon_thickness])
            part_888_1009_bottom();
