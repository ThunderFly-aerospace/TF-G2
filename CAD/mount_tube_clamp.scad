// Clamp of the landing gear mount tube, cut into the plate of the holders 888_2004 and 888_2006.
// Origin is the axis of the tube, the plate lies in the XY plane and the fuselage is in +Y.
// The upper half of the hole stays solid and carries the landing load. The lip under the slit
// is pulled to the tube by one plastic screw inserted from below.

mount_tube_clamp_slit = 1.2;
mount_tube_clamp_grip = 3;       // material between the screw head and the slit
mount_tube_clamp_screw_l = 12;   // length of the plastic screw

// screw_x: distance of the screw from the tube axis, screw_z: height of its axis
module mount_tube_clamp_cut(tube_d, screw_x, screw_z, screw_d, screw_trought_d, screw_head_d)
{
    s = mount_tube_clamp_slit;

    translate([0, 0, -50])
        cylinder(d = tube_d, h = 100, $fn = 60);

    translate([0, -s/2, -50])
        cube([50, s, 100]);

    translate([screw_x, 0, screw_z]) {
        // thread in the solid part
        rotate([-90, 0, 0])
            cylinder(d = screw_d, h = mount_tube_clamp_screw_l - mount_tube_clamp_grip - s/2 + 0.5, $fn = 30);
        rotate([90, 0, 0]) {
            cylinder(d = screw_trought_d, h = 50, $fn = 30);
            translate([0, 0, s/2 + mount_tube_clamp_grip])
                cylinder(d = screw_head_d, h = 50, $fn = 30);
        }
    }
}
