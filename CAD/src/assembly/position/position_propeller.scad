//@set_slicing_config(../slicing/default.ini)

// propeller on the motor shaft, a simplified model for the assembly (it is a bought part)
include <../../../parameters.scad>

propeller_plane = 64;      // distance of the propeller center from the motor base, clears 888_1002
propeller_hub_d = 20;
propeller_hub_h = 10;
propeller_angle = 25;      // displayed rotation

// [radius, chord, thickness/chord], related to the propeller radius
propeller_sections = [
    [0.06, 0.09, 0.50], [0.15, 0.12, 0.25], [0.30, 0.175, 0.14], [0.45, 0.19, 0.12],
    [0.60, 0.175, 0.11], [0.75, 0.145, 0.10], [0.90, 0.10, 0.10], [0.97, 0.065, 0.10], [1, 0.02, 0.15]];

module propeller_section(s){
    r = s[0]*propeller_d/2;
    chord = s[1]*propeller_d/2;
    angle = min(atan(propeller_pitch/(2*PI*r)), 45);
    translate([r, 0, 0]) rotate([angle, 0, 0]) rotate([90, 0, 90])
        linear_extrude(0.05) scale([1, s[2]]) circle(d = chord, $fn = 32);
}

// Rotates counterclockwise when seen from the front, z axis points forward
module propeller(){
    cylinder(d = propeller_hub_d, h = propeller_hub_h, center = true, $fn = 40);
    for(a = [0, 180]) rotate([0, 0, a])
        for(i = [1:len(propeller_sections) - 1]) hull(){
            propeller_section(propeller_sections[i-1]);
            propeller_section(propeller_sections[i]);
        }
}

// same placement as in position_motor.scad
translate([base_patern*3, 0, motor_holder_side_mount_height + 4])
    rotate([0, -90-5, 0]) translate([0, 0, propeller_plane]) {
        color("#505050") rotate([0, 0, propeller_angle]) propeller();
        // propeller adapter and nut
        color("silver") translate([0, 0, -propeller_hub_h/2 - 12]) cylinder(d = 14, h = 12, $fn = 40);
        color("silver") translate([0, 0, propeller_hub_h/2]) cylinder(d = 11, h = 6, $fn = 6);
    }
