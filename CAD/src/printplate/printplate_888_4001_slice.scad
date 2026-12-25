//@set_slicing_config(../../slicing/blade.ini)

//@set_modificator(part_888_4001_edge)
//@set_slicing_config(../../slicing/blade_infill_modif.ini, part_888_4001_edge)

//drzak zadniho kolecka
include <../../parameters.scad>
use <../888_4001.scad>


module vyrez(){

  translate([0, 0, 100])
    cube([80, 80, 50], center = true);
}


translate([-rotor_blade_depth/4, 0, 0])
intersection(){
  part_888_4001();
  vyrez();
}


module part_888_4001_edge(){
translate([-rotor_blade_depth/4, 0, 0])
intersection(){
  part_888_4001_print_modificator();
  vyrez();
}

}

%part_888_4001_edge();
