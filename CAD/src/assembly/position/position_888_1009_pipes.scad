//Vyztuzovaci ramecek pylonu
include <../../../parameters.scad>
use <../../888_1009.scad>

    // from the bottom of the hole in 888_1009 to the top of the hole in 888_1010
    translate([160 + pylon_pipe_offset, 0, 55])
        pylon_pipes(d = 10, below = 0, above = -2);
