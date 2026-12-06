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
/*

3D Hilbert Curve (Node-Rewriting Space-Filling Curve) 

This example generates a 3D space-filling Hilbert curve using four mutually recursive non-terminal 
symbols A, B, C, and D and 90-degree 3D turtle rotations (pitch, roll, and yaw).

The L-system grammar is adapted from the 3D Hilbert curve discussion in Przemyslaw Prusinkiewicz & 
Aristid Lindenmayer's "The Algorithmic Beauty of Plants" (Chapter 1, Section 1.5, Figure 1.19,
p. 20).

The production rules are unchanged from the standard grammar except for adding a sphere symbol @ at 
the start of the axiom and after each forward segment F@ to place joint spheres at all vertices 
without duplicates.

For any number of iterations n (with 2^n - 1 segments per side), the curve is centered at the origin 
and scaled to a 1x1x1 unit cube.

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

// Variables
AddRule("A", "B-F@+CF@C+F@-D&F@^D-F@+&&CF@C+F@+B//")
AddRule("B", "A&F@^CF@B^F@^D^^-F@-D^|F@^B|F@C^F@^A//")
AddRule("C", "|D^|F@^B-F@+C^F@^A&&F@A&F@^C+F@+B^F@^D//")
AddRule("D", "|CF@B-F@+B|F@A&F@^A&&F@B-F@+B|F@C//")

#declare Axiom = "@A"

#declare Iterations = 2;
#declare L_string = L_Transform(Axiom, Iterations)

#declare StackSize = 1;  // minimum stack size (no square brackets used)

#declare InitialAngle = +90; // degrees
#declare InitialLength = 1.0;
#declare InitialRadius = 0.11;

#declare SideLength = (pow(2, Iterations) - 1)*InitialLength;
#declare pStart = SideLength*<-1, +1, +1>/2;

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

union {
    L_DrawAll(
        L_string,
        StackSize,
        pStart,
        +x, +y, +z,  // initial direction vectors
        InitialAngle,
        InitialLength,
        InitialRadius,
        NoMaterials
    )
    scale <1, 1, 1>/SideLength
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
    location <+1.6, +1.6, -2.8>
    look_at < 0.0, -0.1,  0.0>
    angle 40
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
