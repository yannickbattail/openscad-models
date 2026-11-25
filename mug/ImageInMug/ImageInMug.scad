use <../common/wrapAroundCylinder.scad>
use <../common/surfaceData.scad>
use <../common/mug.scad>
use <../nutellaGlass/nutellaGlass.scad>
use <../../BendingLib/BendingLib.scad>

part = "cat"; // [cat, cat_fur, cat_profile, cat_face, red_panda, werefox, mountain, moon, jedi_sith, solo_carbonite, yoda, mountain_lake, denver, christmas, bicicletta, lord_of_the_jedi_potter, savoie, tikawahukwa, rapidash]

/* [Mug] */
// height of the mug
mugHeight = 80; // [70:92]
// external radius of the mug
mugDiameter = 80; // [75:100]
// mug thickness (Width of the wall)
mugThickness = 4; // [1:1:10]
// mug with big handle that can be printed without supports
hasBigHandle = true;
// make a mug compatible with nutella glass
withNutellaGlass = true;
// Number of block
numberOfBlock = 0; // [0:none, 3:3, 4:4, 5:5, 6:6]

/* [Image] */
// image display angle
imageAngle = 90; // [10:360]
// image rotation angle
imageRotation = 45; // [0:360]
// relief multiplier (by default relief is between 0 and 1)
reliefMultiplier = 2; // [0.5:0.5:10]
// image data from imageToMatrix.html
inlineImage = []; //
// show only image or mug (for debug purpose and faster preview)
partialModel = "all"; // [all, image_only, mug_only]

/* [Animation] */
// rotating animation
animation_rotation = false;

$fn = 100;

/* [Hidden] */
is_animated = animation_rotation;
$vpt = is_animated ? [0, 0, 0] : [];
$vpr = is_animated ? [60, 0, animation_rotation ? (365 * $t) : 45] : []; // animation rotate around the object
$vpd = is_animated ? 500 : [];

epsi = 0.01; // epsilon
imageData=[]; // delete

imageMatrixOnCylinder(mugHeight, mugDiameter / 2, imageAngle);
//rotate([0, 0, 180])
//  mugImage(mugHeight, mugDiameter / 2, mugThickness, withNutellaGlass, imageAngle, imageRotation, reliefMultiplier, imageData, partialModel, numberOfBlock, hasBigHandle);

module mugImage(mugHeight, mugRadius, mugThickness, withNutellaGlass, imageAngle, imageRotation, reliefMultiplier, imageMatrix, partialModel = "all", numberOfBlock, hasBigHandle) {
  difference() {
    render() // preview display nothing without this
      union() {
        if (partialModel != "image_only") {
          mug(mugHeight, mugRadius, mugThickness, hasBigHandle);
        }
        if (partialModel != "mug_only") {
          rotate([0, 0, imageRotation]) {
            imageMatrixOnCylinder(mugHeight, mugRadius, imageAngle);
          }
        }
      }
    if (withNutellaGlass) {
      translate([0, 0, mugThickness])
        nutellaGlass(plain = true, nbBlock = numberOfBlock);
    } else {
      translate([0, 0, mugThickness]) {
        cylinder(h = mugHeight - mugThickness + epsi, r = mugRadius - mugThickness);
      }
    }
  }
}

module imageMatrixOnCylinder(height, radius, imageAngle) {
  bend(90)
    translate([100,0,-50]) {
//      cube([10,100,100]);
      color("red")
      rotate([0, -90, 0])
        linear_extrude(10)
          resize([height, 0], auto = true)
            import("images/Santa-Claus-stencil.svg");
    }
}
