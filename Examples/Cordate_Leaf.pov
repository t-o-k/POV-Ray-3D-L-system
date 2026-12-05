// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*

https://github.com/t-o-k/POV-Ray-3D-L-system

Copyright (c) 2026 Tor Olav Kristensen, http://subcube.com

Use of this source code is governed by the GNU Lesser General Public License version 3,
which can be found in the LICENSE file.

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#version 3.7;

#include "../L-system_3D.inc"
#include "colors.inc"

global_settings { assumed_gamma 1.0 }

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*

Cordate Leaf (Polygon Surface Construction)

Based on the "Cordate leaf" L-system in Przemyslaw Prusinkiewicz & Aristid Lindenmayer's
"The Algorithmic Beauty of Plants", Figure 5.5 on page 123 (with the stem growth rule
C -> FFFC adapted from https://www.houdinikitchen.net/2019/12/21/how-to-create-l-systems/).

Note: Because A and B are cleared on the final pass before a sibling branch is added,
the two innermost triangle groups ({ ... }) collapse onto the same stem vertices and
trigger two "Parse Warning: Degenerate triangle" messages, which L_Draw() safely skips.

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#declare NoOfMaterials = 2;
InsertMaterialsFunctions(NoOfMaterials)

#declare Materials =
    array[NoOfMaterials] {
        material {
            texture {
                pigment { color DarkGreen }
            }
        },
        material {
            texture {
                pigment { color Green }
            }
        }
    }

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
/*
// Original ABOP rules (Figure 5.5, p. 123):

#declare Axiom = "[A][B]"

AddRule("A", "[+A{.].C.}")
AddRule("B", "[-B{.].C.}")
AddRule("C", "fC")

// Note on "{.": In the version of the generator used in ABOP (pfg), "{" only starts a polygon, so 
// the first vertex must be recorded explicitly with "." (giving "{."). In the later parametric 
// version (cpfg), as well as in this library, "{" implicitly records the turtle's current position 
// as the first vertex, making a following "." redundant.
*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#declare Axiom = ":@[A][B]"

AddRule("A", ":[+A;{].C.}")
AddRule("B", ":[-B;{].C.}")
AddRule("C", ":FFFC")

#declare InitialIterations = 11;
#declare L_string = L_Transform(Axiom, InitialIterations)

// Stop further branching from the origin, grow the final stem segments, and cap all 24 tips with spheres
AddRule("A", "")
AddRule("B", "")
AddRule("C", ":FFF@")

#declare FinalIterations = 1;
#declare L_string = L_Transform(L_string, FinalIterations);


#declare MaxSquareBracketDepth = 1;
#declare StackSize = MaxSquareBracketDepth*InitialIterations + 1;

union {
    L_DrawAll(
        L_string,
        StackSize,
        <0, 0, 0>,  // start position
        +y, -x, -z,  // initial direction vectors
        16.0,  // initial angle
        1.0,  // initial length
        0.1,  // initial radius
        Materials
    )
    translate -13*y
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

background { color Black }

light_source {
    100*<-3, 5, -4>
    color White
    shadowless
}

camera {
    orthographic
    location -40*z
    look_at 0*z
    angle 80
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
