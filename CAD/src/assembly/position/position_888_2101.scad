//@set_slicing_config(../../slicing/default.ini)

// skid landing gear: carbon mount tubes, skid holders 888_2101 and bent aluminium skids
include <../../../parameters.scad>
use <../../888_2101.scad>

holder_joint = mount_tube_out_d*1.5/2;  // skid tube axis below the holder origin

function unit(v) = v/norm(v);

// arc of radius r which replaces the corner p between points a and b
function bend(a, p, b, r, n = 12) =
    let(u = unit(a - p), v = unit(b - p),
        half = acos(u*v)/2,             // half of the angle between the tubes
        axis = unit(u + v),
        side = unit(u - v),
        center = p + axis*r/sin(half))
    [for(i = [0:n]) let(w = (90 - half)*(1 - 2*i/n))
        center - axis*r*cos(w) + side*r*sin(w)];

module skid_tube(points){
    for(i = [1:len(points) - 1])
        hull() for(p = [points[i-1], points[i]]) translate(p) sphere(d = skid_tube_d, $fn = 24);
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

// one tube with two bends
module skid(){
    y0 = skid_mount_tube_length/2 + holder_joint;
    f = skid_front_position; r = skid_rear_position;
    ground = f[1] - skid_height;
    function side(z, z0) = y0 + (z0 - z)/tan(skid_angle);
    top = 12;
    front_top = [f[0], side(f[1] + top, f[1]), f[1] + top];
    front_corner = [f[0], side(ground, f[1]), ground];
    rear_corner = [r[0], side(ground, r[1]), ground];
    rear_top = [r[0], side(r[1] + top, r[1]), r[1] + top];
    skid_tube(concat([front_top],
        bend(front_top, front_corner, rear_corner, skid_bend_radius),
        bend(front_corner, rear_corner, rear_top, skid_bend_radius),
        [rear_top]));
}

color("silver") for(m = [0, 1]) mirror([0, m, 0]) skid();
