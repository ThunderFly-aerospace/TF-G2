#!/usr/bin/env python3
"""Run OpenSCAD and add the AMF export that newer versions no longer have.

Usage: openscad_amf.py <openscad command> [openscad arguments]

If the output file (-o) is an AMF, OpenSCAD exports an ASCII STL, which is then
converted. Other calls are passed to OpenSCAD unchanged. processor3D needs AMF for
slicing, use it with OPENSCAD_BIN="python3 .../openscad_amf.py /path/to/openscad".
"""

import os
import subprocess
import sys
import tempfile


def stl_to_amf(stl_file, amf_file):
    vertices = {}
    corners = []
    with open(stl_file) as stl:
        for line in stl:
            words = line.split()
            if words and words[0] == 'vertex':
                corners.append(vertices.setdefault(tuple(words[1:4]), len(vertices)))
    if not corners or len(corners) % 3:
        sys.exit('openscad_amf.py: no valid geometry for {}'.format(amf_file))

    with open(amf_file, 'w') as amf:
        amf.write('<?xml version="1.0" encoding="UTF-8"?>\n<amf unit="millimeter">\n')
        amf.write(' <object id="0">\n  <mesh>\n   <vertices>\n')
        for vertex in vertices:
            amf.write('    <vertex><coordinates><x>{}</x><y>{}</y><z>{}</z></coordinates></vertex>\n'.format(*vertex))
        amf.write('   </vertices>\n   <volume>\n')
        for i in range(0, len(corners), 3):
            triangle = corners[i:i + 3]
            if len(set(triangle)) == 3:
                amf.write('    <triangle><v1>{}</v1><v2>{}</v2><v3>{}</v3></triangle>\n'.format(*triangle))
        amf.write('   </volume>\n  </mesh>\n </object>\n</amf>\n')


def main():
    command = sys.argv[1:]
    if not command:
        sys.exit(__doc__)
    output = command.index('-o') + 1 if '-o' in command else None
    if output is None or not command[output].endswith('.amf'):
        sys.exit(subprocess.call(command))

    amf_file = command[output]
    with tempfile.TemporaryDirectory() as folder:
        stl_file = os.path.join(folder, 'model.stl')
        command[output] = stl_file
        code = subprocess.call(command + ['--export-format', 'asciistl'])
        if code:
            sys.exit(code)
        stl_to_amf(stl_file, amf_file)


if __name__ == '__main__':
    main()
