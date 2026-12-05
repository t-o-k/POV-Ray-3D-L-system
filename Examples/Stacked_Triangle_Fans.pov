// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*

https://github.com/t-o-k/POV-Ray-3D-L-system

Copyright (c) 2026 Tor Olav Kristensen, http://subcube.com

Use of this source code is governed by the GNU Lesser General Public License version 3,
which can be found in the LICENSE file.

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#version 3.7;

#include "colors.inc"
#include "../L-system_3D.inc"

global_settings { assumed_gamma 1.0 }

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*

Stacked Triangle Fans (Triangle Stack & Material Cycling) 

This example demonstrates how triangle groups { ... }, vertex recording ., and material cycling ; 
work together by placing two parallel polygons side by side [A]++f--B to contrast two recursive 
patterns:

1. Rule A, unclosed triangle groups: Opens a new triangle group { at each vertex without ever
   closing it with }. Because unclosed groups are discarded when L_Draw() finishes, only the
   spheres and cylinders are rendered for the first polygon.

2. Rule B, cross-iteration balanced groups: Balances the drawing state [ ... ] locally in each
   step, while splitting the triangle group { ... } across iterations - a common pattern in
   "The Algorithmic Beauty of Plants". As the recursion unwinds, each nested group closes with }
   in reverse order, generating a stack of overlapping triangle fans with cycling materials.

With an initial turning angle of 45 degrees, 8 iterations (equals 360/45) form a closed octagon.
The resulting 3D assembly is rendered in a 3x5 grid from multiple viewing angles.

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#declare NoOfMaterials = 4;

#declare Materials =
    array[NoOfMaterials] { 
        material {
            texture {
                pigment { color Yellow }
            }
        },
        material {
            texture {
                pigment { color Red }
            }
        },
        material {
            texture {
                pigment { color Green }
            }
        },
        material {
            texture {
                pigment { color Blue }
            }
        }
    }
;

InsertMaterialsFunctions(NoOfMaterials)

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#declare Axiom = "[A]++f--B";

AddRule("A", ";{^F@.A")
AddRule("B", "[;^F@B.].}")

// To make a closed octagon: 8 * 45 degrees = 360 degrees
#declare Iterations = 8;
#declare InitialAngle = 45;

#declare MaxSquareBracketDepth = 1;
#declare StackSize = MaxSquareBracketDepth*Iterations;

#declare OctagonPairs =
    union {
        L_DrawAll(
            L_Transform(Axiom, Iterations),
            StackSize,
            <0, 0, 0>,  // start position
            +y, -x, +z,  // initial direction vectors
            InitialAngle,
            1.0,  // initial length
            0.06,  // initial radius
            Materials
        )
        // Move center of octagon pair to origin
        translate <+1, +1, -1 - sqrt(2)>/2
    }

#declare FiveOctagonPairs =
    union {
        object {
            OctagonPairs
            rotate -60*y
            translate -6*x
        }
        object {
            OctagonPairs
            rotate -30*y
            translate -3*x
        }
        object {
            OctagonPairs
        }
        object {
            OctagonPairs
            rotate +30*y
            translate +3*x
        }
        object {
            OctagonPairs
            rotate +60*y
            translate +6*x
        }
    }

object {
    FiveOctagonPairs
    rotate -45*x
    translate -4*y
}
object {
    FiveOctagonPairs
}
object {
    FiveOctagonPairs
    rotate +45*x
    translate +4*y
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

background { color Gray10 }

camera {
    orthographic
    location -13*z
    look_at  0*z
}

light_source {
    100*<-3, 5, -4>
    color White
    shadowless
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
