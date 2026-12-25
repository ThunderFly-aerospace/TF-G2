// Simple M3 fasteners for assembly renders, only what the assembly needs (ISO 7380 screws, nuts, washers).
// Dimensions are the same as in NopSCADlib, which prints dozens of deprecation warnings when included.

// screw with a dome head, head above z = 0, shaft below
module m3_dome_screw(length)
{
    head_d = 5.7;
    head_h = 1.65;
    head_edge = 0.38;    // height of the cylindrical edge of the head
    socket = 2.0;        // hex key size
    socket_depth = 1.04;
    dome_h = head_h - head_edge;
    dome_r = (pow(head_d/2, 2) + dome_h*dome_h)/(2*dome_h);

    color([0.7, 0.7, 0.7]) {
        difference() {
            rotate_extrude($fn = 48)
                intersection() {
                    translate([0, head_h - dome_r]) circle(dome_r, $fn = 180);
                    square([head_d/2, head_h]);
                }
            translate([0, 0, head_h - socket_depth])
                cylinder(d = socket/cos(30), h = head_h, $fn = 6);
        }
        translate([0, 0, -length]) cylinder(d = 3, h = length + 0.01, $fn = 32);
    }
}

module m3_nut()
{
    color([0.7, 0.7, 0.7]) linear_extrude(2.4) difference() {
        circle(d = 6.4, $fn = 6);
        circle(d = 3, $fn = 32);
    }
}

// children are placed on the top of the washer
module m3_washer()
{
    color([0.8, 0.8, 0.8]) linear_extrude(0.45) difference() {
        circle(d = 7, $fn = 48);
        circle(d = 3.2, $fn = 32);
    }
    translate([0, 0, 0.5]) children();
}
