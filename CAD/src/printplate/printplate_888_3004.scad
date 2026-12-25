//@set_slicing_config(../../slicing/tail.ini)

//@set_modificator(part_888_3004_modif_a)
//@set_slicing_config(../../slicing/blade_center_parts.ini, part_888_3004_modif_a)

//@set_modificator(part_888_3004_modif_b)
//@set_slicing_config(../../slicing/tail_center.ini, part_888_3004_modif_b)

//dil pro pripevneni tazneho motoru
include <../../parameters.scad>
use <../888_3004.scad>

part_888_3004();


module part_888_3004_modif_a() part_888_3004_modif_hand();
module part_888_3004_modif_b() part_888_3004_modif_pipe();
