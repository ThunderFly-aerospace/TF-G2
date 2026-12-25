// This enable generation png from blender:
//@blender_template(../build_manual/blender/build_manual_template.blend)
//@blender_updater=../build_manual/update_render_src.py
//
// FIXME: this may fails in generation PNG from blender
//        due to parameter in translate
//        p3D do not understand remarks /* .. */
// # skip processing from blender
//@no_blend

//@set_slicing_config(../slicing/default.ini)
include <../../parameters.scad>

// smooth curves of parts without their own $fn
$fa = 6;
$fs = 0.25;

// Complete autogyro in the current configuration: wide fuselage, one-tube pylon,
// free-flap rotor and skid landing gear (issue #128).

// fuselage
include <position/position_888_1001.scad>
include <position/position_888_1002.scad>
include <position/position_888_1003.scad>
include <position/position_888_1006.scad>
include <position/position_888_1018.scad>
include <position/position_motor.scad>
include <position/position_propeller.scad>
include <position/position_screw_01.scad>
include <position/position_screw_02.scad>
include <position/position_screw_03.scad>

// pylon
include <position/position_888_1007.scad>
include <position/position_888_1007_silentblocks.scad>
include <position/position_888_1008.scad>
include <position/position_888_1009.scad>
include <position/position_888_1009_pipes.scad>

// rotor head and rotor
include <position/position_rotorhead.scad>
include <position/position_888_4008.scad>
include <position/position_rotor.scad>

// skid landing gear
include <position/position_888_2004.scad>
include <position/position_888_2006.scad>
include <position/position_888_2101.scad>

// tail
include <position/position_888_3007.scad>
include <position/position_888_3008.scad>
include <position/position_tailPipe.scad>
include <position/position_888_3000.scad>
include <position/position_rudder_axis.scad>
