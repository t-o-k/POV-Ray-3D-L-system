// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*

Use of this source code is governed by the GNU Lesser General Public License version 3,
which can be found in the LICENSE file.

2D version:
    "Combination of islands and lakes" from Przemyslaw Prusinkiewicz & Aristid Lindenmayer's
    "The Algorithmic Beauty of Plants", Figure 1.8 on page 9

3D version:
    Adapted from Laurens Lapre's "Lparser" (BOP05.LS) by Droj and Tor Olav Kristensen

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#version 3.7;

#include "../L-system_3D.inc"

global_settings { assumed_gamma 1.0 }

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*

3D Islands and Lakes (Edge-Rewriting Layered Fractal)

This example extends Mandelbrot's classic 2D "islands and lakes" fractal into a 3D multi-layered
structure. The axiom X+X+X+X builds four symmetric sides, where X adds a vertical square frame 
^F+F+F+F+ and shifts vertically &f to a new layer at each iteration while resetting the material : 
Meanwhile, F subdivides into connected islands F and disconnected gaps f with material cycling ;

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#declare NoOfMaterials = 4;

#declare Materials =
    array[NoOfMaterials] {
        material {
            texture {
                pigment { color rgb <1.000, 0.125, 0.125> }
            }
        },
        material {
            texture {
                pigment { color rgb <0.125, 1.000, 0.125> }
            }
        },
        material {
            texture {
                pigment { color rgb <0.125, 0.125, 1.000> }
            }
        },
        material {
            texture {
                pigment { color rgb <1.000, 1.000, 1.000> }
            }
        }
    }

InsertMaterialsFunctions(NoOfMaterials)

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

// Variables
AddRule("X", ":^F+F+F+F+&f")
AddRule("F", "F@+f@-FF@+F@+FF@+Ff@+FF@-f@+FF@-F@-FF@-Ff@-FFF")
AddRule("f", "ffffff;")

#declare Axiom = "X+X+X+X";

#declare Iterations = 3;  // Produces 8832 objects
#declare L_string = L_Transform(Axiom, Iterations);

#declare StackSize = 1;  // minimum stack size (no square brackets used)

#declare pStart = <0, 0, 0>;

#declare InitialAngle = +90.0;  // degrees
#declare InitialLength = 2.0;
#declare InitialRadius = 0.4;

union {
    L_DrawAll(
        L_string,
        StackSize,
        pStart,
        x, y, z,
        InitialAngle,
        InitialLength,
        InitialRadius,
        Materials
    )
    rotate 45*y
    translate 10*<-4, -3, +5>
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

background { color rgb <1, 1, 1>/40 }

light_source {
    5*<-3, +20, -20>
    color rgb <1, 1, 1>
    shadowless
}

camera {
    perspective
    location 27*<-1, 0, -5>
    look_at <0, 0, 0>
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
