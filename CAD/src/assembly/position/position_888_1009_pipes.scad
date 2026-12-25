//Vyztuzovaci ramecek pylonu
include <../../../parameters.scad>
use <../../888_1009.scad>

    // from the bottom of the hole in 888_1009 to the top of the hole in 888_1010
    translate(pylon_position + [pylon_pipe_offset, 0, 0])
        pylon_pipes(d = 10, below = 0, above = 0);
