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

3D Flowering Plant (Multi-Rule Branching, Leaves, and Flowers)

This example generates a 3D flowering plant using separate rules for the main plant structure P 
internodes I stem segments S leaves L flowers W pedicels C and flower wedges G 

It demonstrates 3D branching with pitch, roll, and yaw, radius scaling # multi-material assignment
: ; and polygon surfaces { ... } for leaves and five-petaled blossoms.

The L-system grammar is adapted from Przemyslaw Prusinkiewicz & Aristid Lindenmayer's
"The Algorithmic Beauty of Plants" (Chapter 1, Section 1.6.3, Figure 1.26, p. 27), with the
following changes from the original rules:

- Material switches : and ; are added for the stem, leaves, petals, and stamens.
- Sphere symbols @ are placed at stem bends and stamen tips to form smooth joints.
- Because { implicitly records the start position as the first vertex in this library, the final 
  return move and closing vertex -f. in L and +f. in G are omitted to avoid degenerate triangles.

At 5 iterations, three copies of the plant are rendered side by side from different viewing angles.

*/
// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#declare NoOfMaterials = 4;

#declare Materials =
    array[NoOfMaterials] { 
        material {
            texture {
                pigment { color Brown }
            }
        },
        material {
            texture {
                pigment { color Green*0.6 }
            }
        },
        material {
            texture {
                pigment { color Blue*1.4 }
            }
        },
        material {
            texture {
                pigment { color Yellow*1.2 }
            }
        }
    }

InsertMaterialsFunctions(NoOfMaterials)

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

#declare RadiusScale = 0.7; 
#declare RadiusIncrement = 0.0;
InsertRadiusFunctions(RadiusScale, RadiusIncrement)

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10

/*
Original ABOP rules:

    Axiom: P
    Angle: 18 degrees

    P -> I+[P+W]--//[--L]I[++L]-[PW]++PW
    I -> FS[//&&L][//^^L]FS
    S -> SFS
    L -> [{+f.-ff.-f.+|+f.-ff.-f.}]
    W -> [&&&C/G////G////G////G////G]
    C -> FF
    G -> [#^F][{&&&&-f.+f.|-f.+f.}]
*/

#declare Axiom = "P"

// Plant
AddRule("P", "I@+[P+W]--//[--L]I@[++L]-[PW]++PW")
// Internode
AddRule("I", "FS[//&&L][//^^L]FS")
// Stem segment
AddRule("S", ":SFS")
// Leaf
AddRule("L", "[:;{+f.-ff.-f.+|+f.-ff.}]")
// Flower
AddRule("W", "[&&&C:;;/G////G////G////G////G]")
// Pedicel
AddRule("C", "FF")
// Wedge
AddRule("G", "[#:;;;^F@][{&&&&-f.+f.|-f.}]")


#declare MaxSquareBracketDepth = 1;

#declare Iterations = 5;

#declare StackSize = MaxSquareBracketDepth*Iterations;

#declare Plant =
    union {
        L_DrawAll(
            L_Transform(Axiom, Iterations),
            StackSize,
            <0, 0, 0>,  // start position
            +y, -x, -z,  // initial direction vectors
            +18.0,  // initial angle
            2.0,  // initial length
            0.2,  // initial radius
            Materials
        )
        translate -60*y
    }

object {
    Plant
    rotate -180*y
    translate -100*x
}

object {
    Plant
    rotate -45*y
}

object {
    Plant
    rotate +45*y
    translate +100*x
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
    location -180*z
    look_at  0*z
    angle 80
}

// ===== 1 ======= 2 ======= 3 ======= 4 ======= 5 ======= 6 ======= 7 ======= 8 ======= 9 ======= 10
