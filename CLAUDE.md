# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

TF-G2 is a mostly 3D-printed training autogyro by ThunderFly. The repository holds parametric OpenSCAD sources plus the generated STL/PNG/Blender outputs. There is no test suite or linter; a change is checked by rendering the part and looking at the geometry.

The default branch is `4s` (not `master`); long-lived `4s_*` branches are hardware variants. Versions are named `TF-G2/<version>` after their branch, the current one is `TF-G2/4S` (rules in `CONTRIBUTING.md`). Most source comments, and most GitHub issues, are in Czech; issue titles should be in English.

Libraries in `CAD/src/lib/` and the slicer profiles in `CAD/slicing/3Dprinter_configs` are git submodules with SSH URLs: `git submodule update --init --recursive`.

## Build

The Makefiles are thin configurations of `utils/Makefile`, which runs `processor3D` on every `.scad` file in one directory (subdirectories are not visited):

```sh
cd CAD/src && make                     # parts -> CAD/stl, CAD/png
cd CAD/src/assembly/position && make   # positioned parts -> CAD/stl/position_*.stl
cd CAD/src/assembly && make            # assemblies; images go to doc/assembly_guide/img
cd CAD/src/printplate && make PRINTER=mini   # 3MF and gcode for printing
```

- `processor3D` is a private ThunderFly tool. It is not on PyPI; CI installs it from a private repository.
- `utils/Makefile` prefixes the `processor3D` call with `-`, so **`make` succeeds even when a part fails**. Read the output, or run `make STRICT= -k` as CI does.
- `make` first symlinks the `.ini` profiles for `PRINTER` (`mini`, `edee`, `ender3`, `mlab3d`) into `CAD/slicing/` and deletes them at the end. Edit profiles in the submodule, not there.
- `OPENSCAD_BIN`, `SLIC3R_BIN` and `BLENDER_BIN` select the binaries `processor3D` runs.
- CI renders everything with the release of our OpenSCAD fork named in `.github/actions/setup/action.yml` (`openscad-release`).
- Use the `master` branch of `processor3D` (it is not the default branch on GitHub). It converts the `//@` directives to `slicer_modifier()` of the fork and slices a 3MF; other branches need AMF, which the fork cannot export.
- `SKIP="<name> ..."` leaves files out of `make`. CI uses it for printplates that do not fit the printer (`skip` in `printable_files.yml`); any other failed file fails the job.
- Both workflows share `.github/actions/setup`, which reads the private repositories with the `PAT` organization secret.

### Single parts and checks

OpenSCAD: use the fork in /home/kaklik/repos/TF/openscad, read its doc/modeling-with-claude.md first.

```sh
OS=/home/kaklik/repos/TF/openscad/scripts/openscad-headless.sh; OUT=$(mktemp -d)
$OS CAD/src/888_1007.scad -o $OUT/888_1007.stl --summary all
```

Do not use `openscad` from `PATH` (2021.01): it skips the fork's extensions with only a warning. The full assembly takes seconds. Exit code is 0 even with warnings, so read the output or add `--hardwarnings`. `assembly/full_assembly.scad` prints no warnings; keep it so, because it also prints lengths for the builder (`ECHO: "Rudder axis: cut ..."`).

To get PNG views of an existing STL (it never compiles SCAD), run from `CAD/src`:

```sh
python3 -m tools.render_preview 888_1003 --views iso,top,front,right   # reads CAD/stl/888_1003.stl
python3 -m tools.render_preview $OUT/888_1007.stl                      # any STL path
```

Output goes to the git-ignored `CAD/src/previews/`, with a JSON file giving bounding box and volume. It needs the ThunderFly-internal `cad_preview_tools` package. The committed STL may be older than its `.scad`, so compile first when checking a change.

## Source architecture

Each part passes through up to three layers of `.scad` files:

1. **`CAD/src/888_NNNN.scad`** defines the geometry as a module `part_888_NNNN` (`module part_888_1003()`; OpenSCAD deprecates names starting with a digit), often with helpers such as `part_888_1003_part(i)` for pieces split to fit the printer. The file also calls the module at the top level for preview.
2. **`CAD/src/printplate/printplate_888_NNNN*.scad`** `use`s the part and lays it out for printing. Suffixes are print variants: split pieces (`1003a`), motor or blade angles (`1002_5`), battery packs (`1018_4s_5000`).
3. **`CAD/src/assembly/position/position_888_NNNN.scad`** `use`s the part and places it in aircraft coordinates. `assembly/*.scad` only `include` these files; subsystems are switched by commenting includes in and out, so a part missing from a render is often just commented out. `assembly/full_assembly.scad` is the complete aircraft in its current configuration (wide fuselage, one-tube pylon, free-flap rotor, skid landing gear); update it when a part is replaced.

Number groups: `1xxx` fuselage, motor mount, pylon, rotor head and battery case; `2xxx` landing gear; `3xxx` tail; `4xxx` rotor, blades and free-flap hub; `9xxx` accessories (GPS box, weighing-scale holder).

`CAD/parameters.scad` is the shared source of dimensions and pulls in `CAD/bolt_parameters.scad` (screw and nut sizes, marked deprecated). Changing a value there affects many parts: `CAD/deps/*.dep` lists the files each part depends on. Because `use` imports modules but not variables, every file at every layer `include`s `parameters.scad` itself.

Things that are easy to miss:

- `888_1018.scad` and `888_1018_short_wide.scad` both define `module part_888_1018()`. The assembly uses the short, wide one, while `printplate_888_1018_4s_5000.scad` uses the other.
- Several parts are superseded variants that are still in the tree: `888_2002`/`888_2003` (old legs and wheel), `888_4002`-`888_4007` (old rotor hub), `888_3006` (collides with the rear skid tube, use `888_3007` and `888_3008`).
- Values marked `FIXME` in `parameters.scad` (`skid_*`, `propeller_*`, `tail_pipe_overhang`, `rudder_axis_d`) are estimates (photos in issue #128, FlightGear model). Most affect only the assembly, but `skid_flare` also sets the holes in the printed 888_2101 and `rudder_axis_d` those in 888_3001/3002/3004.
- The tail pipe hangs under the fuselage and descends aft by about 10°: 888_3007 holds its front end, 888_3008 clamps it below the rear skid tube. `tail_pipe_angle`, `tail_pipe_origin` and `tail_position` are computed from these two mounts; the positions of all tail parts use them.
- `lib/TFSLOT01` points to its branch `TF-G2_warnings`, not to the branch named in `.gitmodules`, so `git submodule update --remote` would lose the fixes. Push submodule commits before this repository (`git push --recurse-submodules=check`).
- `assembly/yasim_assembly.scad` is obsolete and its warnings (`rotor_head`, `part_888_2002`) in the CI log are known.
- `pylon_pipe_length` in `parameters.scad` sets the height of the rotor head in the assembly and the length of the printed pylon cover 888_1008.
- Newer OpenSCAD versions skip `assign()` and `polyhedron(triangles=)` with only a warning, which silently removes geometry. Use `let()` and `faces`. `lib/polyScrewThread.scad` is a fixed copy of the `stdlib` file for this reason.
- Some modules take `draft` (default usually `true`), which lowers facet counts. Printplates should pass `draft=false`.
- Screws in the assembly come from `CAD/fasteners.scad`. Do not include `NopSCAD/lib.scad`, it prints dozens of deprecations and changes `$fa`/`$fs` of the whole assembly.
- `rudder_axis_*` in `parameters.scad` set the holes in 888_3001/3002/3004 and the length of the carbon rod.
- `week` in `parameters.scad` is a dummy value for the text embossed on parts.

### processor3D directives

Comments starting with `//@` are read by `processor3D` and are not ordinary comments; keep them when editing:

- `//@set_slicing_config(../../slicing/<profile>.ini[, module])` selects the slicer profile for the file, or for one modifier module.
- `//@set_modificator(module)` marks a module as a slicer modifier volume (blades and tail).
- `//@blender_template(...)`, `//@blender_updater=...` and `//@no_blend` control Blender rendering of assemblies.

## Generated files

`render_previews.yml` runs on every push that touches a `.scad` or `.ini` file. It deletes and regenerates `CAD/stl` and `CAD/png`, updates `CAD/blender/TF-G2_automatic.blend` from `CAD/stl/position*.stl`, and commits the result to the same branch as "Automatic commit from workflow". So don't hand-edit those outputs, leave them out of source commits, and expect to pull after pushing.

`printable_files.yml` builds the printplates and pushes gcode to the separate `ThunderFly-aerospace/gcodes` repository. Gcode is git-ignored here. For flight safety, the project advises against slicing the parts yourself: only gcode produced by `processor3D` with the ThunderFly profiles is meant for flight.

Build-manual figures are separate: `CAD/src/build_manual/src/*.json` describes a scene (STLs, materials, camera), rendered from `CAD/src/build_manual` with:

```sh
blender blender/build_manual_template.blend --background --python update_render_src.py -- --config src/buildmanual_0002.json
```
