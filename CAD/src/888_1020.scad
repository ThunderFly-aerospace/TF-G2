include <../parameters.scad>

use <./lib/stdlib/hlava_na_sroub.scad>

module part_888_1020(){
    hlava_na_sroub(head_diameter = 20, head_height = 3, tooth_diameter = 3, neck_height = 7 );
}

part_888_1020();
