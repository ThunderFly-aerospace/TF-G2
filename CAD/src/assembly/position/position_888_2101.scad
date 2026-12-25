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

// Skid legs lean away from each other, lean: 1 front leg, -1 rear leg
for(pl = [[skid_front_position, 1], [skid_rear_position, -1]]) let(p = pl[0], lean = pl[1])
    translate([p[0], 0, p[1]]) {
        color("#303030") rotate([90, 0, 0]) difference(){
            cylinder(d = mount_tube_out_d, h = skid_mount_tube_length, center = true, $fn = 40);
            cylinder(d = mount_tube_in_d, h = skid_mount_tube_length + 1, center = true, $fn = 40);
        }
        // tube is inserted in the holder, its end sits on the holder origin
        // side: 1 left (-y), -1 right (+y)
        for(side = [1, -1])
            translate([0, -side*skid_mount_tube_length/2, 0])
                rotate([-side*90, 0, 0]) part_888_2101(lean = lean, side = side);
    }

// one tube with two bends
module skid(){
    y0 = skid_mount_tube_length/2 + holder_joint;
    f = skid_front_position; r = skid_rear_position;
    ground = f[1] - skid_height;
    // point of the leg axis in height z, p is the mount tube position
    function leg(p, lean, z) = [p[0] + lean*(z - p[1])*tan(skid_flare),
                                y0 + (p[1] - z)/(tan(skid_angle)*cos(skid_flare)),
                                z];
    top = 12;
    front_top = leg(f, 1, f[1] + top);
    front_corner = leg(f, 1, ground);
    rear_corner = leg(r, -1, ground);
    rear_top = leg(r, -1, r[1] + top);
    skid_tube(concat([front_top],
        bend(front_top, front_corner, rear_corner, skid_bend_radius),
        bend(front_corner, rear_corner, rear_top, skid_bend_radius),
        [rear_top]));
}

color("silver") for(m = [0, 1]) mirror([0, m, 0]) skid();
