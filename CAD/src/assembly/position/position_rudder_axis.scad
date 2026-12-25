//@set_slicing_config(../../slicing/default.ini)

// rudder axis: carbon rod on the bottom of the hole in 888_3001, its length follows from the holes
include <../../../parameters.scad>

echo(str("Rudder axis: cut the carbon rod of diameter ", rudder_axis_d, " mm to length ", rudder_axis_length, " mm"));

color("#303030")
    translate(tail_pipe_origin) rotate([0, -tail_pipe_angle, 0])
        translate(tail_position)
        rotate([0, -rudder_inclination, 0])
            translate([rudder_axis_x, 0, rudder_axis_bottom])
                cylinder(d = rudder_axis_d, h = rudder_axis_length, $fn = 20);
