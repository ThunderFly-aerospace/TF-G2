//@set_slicing_config(../../slicing/default.ini)

// skid landing gear: carbon mount tubes, skid holders 888_2101 and bent aluminium skids
include <../../../parameters.scad>
use <../../888_2101.scad>

holder_joint = mount_tube_out_d*1.5/2;  // skid tube axis below the holder origin

module skid_tube(a, b){
    hull() for(p = [a, b]) translate(p) sphere(d = skid_tube_d, $fn = 16);
}

for(p = [skid_front_position, skid_rear_position])
    translate([p[0], 0, p[1]]) {
        color("#303030") rotate([90, 0, 0]) difference(){
            cylinder(d = mount_tube_out_d, h = skid_mount_tube_length, center = true, $fn = 40);
            cylinder(d = mount_tube_in_d, h = skid_mount_tube_length + 1, center = true, $fn = 40);
        }
        // tube is inserted in the holder, its end sits on the holder origin
        for(m = [0, 1]) mirror([0, m, 0])
            translate([0, skid_mount_tube_length/2, 0])
                rotate([90, 0, 0]) 888_2101();
    }

// bends of the skid are not modeled precisely, see FIXME in parameters.scad
module skid(){
    y0 = skid_mount_tube_length/2 + holder_joint;
    f = skid_front_position; r = skid_rear_position;
    ground = f[1] - skid_height;
    function side(z, z0) = y0 + (z0 - z)/tan(skid_angle);
    top = 12;
    skid_tube([f[0], side(f[1] + top, f[1]), f[1] + top], [f[0], side(ground, f[1]), ground]);
    skid_tube([f[0], side(ground, f[1]), ground], [r[0], side(ground, r[1]), ground]);
    skid_tube([r[0], side(ground, r[1]), ground], [r[0], side(r[1] + top, r[1]), r[1] + top]);
}

color("silver") for(m = [0, 1]) mirror([0, m, 0]) skid();
