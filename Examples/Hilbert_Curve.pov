// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*

https://github.com/t-o-k/POV-Ray-3D-L-system

Copyright (c) 2023-2026 Tor Olav Kristensen, http://subcube.com

Use of this source code is governed by the GNU Lesser General Public License version 3,
which can be found in the LICENSE file.

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#version 3.7;

#include "../L-system_3D.inc"

global_settings { assumed_gamma 1.0 }

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

// Variables
AddRule("A", "B-F@+CF@C+F@-D&F@^D-F@+&&CF@C+F@+B//")
AddRule("B", "A&F@^CF@B^F@^D^^-F@-D^|F@^B|F@C^F@^A//")
AddRule("C", "|D^|F@^B-F@+C^F@^A&&F@A&F@^C+F@+B^F@^D//")
AddRule("D", "|CF@B-F@+B|F@A&F@^A&&F@B-F@+B|F@C//")

#declare Axiom = "@A";

#declare Iterations = 2;
#declare L_string = L_Transform(Axiom, Iterations);

#declare StackSize = 1;  // minimum stack size (no square brackets used)
#declare pStart = <-1.5, +1.5, +1.5>;

#declare InitialAngle = +90; // degrees
#declare InitialLength = 1.0;
#declare InitialRadius = 0.11;

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

union {
    L_Draw(
        L_string,
        StackSize,
        pStart,
        x, y, z,
        InitialAngle,
        InitialLength,
        InitialRadius,
        NoMaterials,
        true,
        true,
        true
    )
    pigment { color rgb <0.1, 0.1, 0.2> }
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

light_source {
    100*<-3, -2, -4>
    color rgb <1, 1, 1>*2
    shadowless
}

background { color rgb <1.0, 1.0, 1.0> }

camera {
    location <+4.8, +4.8, -8.4>
    look_at < 0.0, -0.2,  0.0>
    angle 40
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
