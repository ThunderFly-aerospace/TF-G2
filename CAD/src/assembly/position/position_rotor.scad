include <../../../parameters.scad>
use <../../888_4001.scad>
use <../../888_4009.scad>
use <../../888_4010.scad>
use <../../888_4011.scad>

rotor_collective = 1.5;  // 888_4010 variant, see printplates

// free-flap hub sits on the top of 888_4008, see position_888_4008.scad
translate([175, 0, rotor_head_position_z + 69.35]) rotate([0, 0, 90]) {
    part_888_4009();
    translate([0, 0, -3]) part_888_4011();

    for(r = [0, 180])
        rotate([0, 0, r])
            translate([free_flap_ax_offset, 0, (free_flap_bearings_outer_diameter + free_flap_bearing_add)/2]) {
                part_888_4010(rotor_collective);
                // screw holes of the blade match the holes of the blade holder
                rotate([rotor_collective, 0, 0])
                    rotate([0, 0, -90]) rotate([90, 0, 0])
                        translate([-rotor_blade_depth/4, -blade_rod2_position[1],
                                   -(rotor_blade_length - blade_mount_screw_offset) - free_flap_blade_d - free_flap_blade_first_screw])
                            part_888_4001();
            }
}
