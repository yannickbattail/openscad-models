
// part to generate
part = "all"; // [all, holder, rail]

// length of the model
length=300; // [10:5:300]

width=20;

depth=40;

/* [resolution] */
// resolution
$fn=100;

/* [Animation] */
// rotating animation
animation_rotation = false;

/* [Hidden] */
is_animated = animation_rotation;
$vpt = is_animated?[0, 0, 0]:$vpt;
$vpr = is_animated?[60, 0, animation_rotation?(365 * $t):45]:$vpr;  // animation rotate around the object
$vpd = is_animated?200:$vpd;
epsi = 0.01; // epsilon

if (part == "holder") {
  holder(width, depth);
} else if (part == "rail") {
  rail(length, width, depth);
} else {
  holder(width, depth);
  rail(length, width, depth);
}

module rail(length, width, depth) {
  difference() {
    cube([width, depth, length], center=false);
    translate([-epsi, -epsi, -epsi])
      cube([15, 30, length+2*epsi], center=false);
  }
  translate([0,0,length-10])
    cube([width, depth, 10], center=false);
  cube([width, depth, 10], center=false);
  translate([0,0,length])
    fixation(width);
  translate([0,0,-width])
    fixation(width);
  teeth(length, width);
}
module teeth(length, width) {
  for (i=[1:2:length]) {
    translate([0, depth, i])
      tooth(width);
  }
}
module tooth(width) {
  color("orange")
  translate([width,0,0])
    rotate([-90,-0,90])
      linear_extrude(width)
        polygon([[0,1], [2,0], [0,-1]]);
}

module fixation(width) {
  thickness=4;
  difference() {
    cube([width, thickness, width], center = false);
    translate([width/2,-1, width/2])
    rotate([-90, 0, 0])
      cylinder(d=3, h=thickness+2);
  }
}

module holder(width, depth) {
  d=35;
  translate([0,0,100]) {
    difference() {
      union() {
        translate([width / 2, depth + d / 2 + 3, 0]) {
          cylinder(d = d, h = 10);
        }
        translate([width / 2-d/2, depth - 15, 0]) {
          difference() {
            cube([d, 35, 10]);
            translate([d/2-10, 5, -epsi])
              cube([d, 13, 10 + 2 * epsi]);
            translate([d/2+5-1, -epsi, -epsi])
              cube([d, 13 + 2 * epsi, 10 + 2 * epsi]);
          }
        }
      }
      translate([width / 2, depth + d / 2 + 3, 0]) {
        translate([0, 0, epsi])
          cylinder(d1 = 0, d2 = d - 2, h = 10);
      }
    }
  }
}
