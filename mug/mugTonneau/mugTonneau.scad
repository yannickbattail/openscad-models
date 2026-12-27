use <../common/mug.scad>
use <../nutellaGlass/nutellaGlass.scad>

// text on the mug
texte = "Prénom";

// add the drawing of montains on the other side
with_mountains = true;

/* [text] */
// adjust text height
text_height = 44;

// add some boldness to the text
text_boldness = 0;

// The generated text has an ascent (height above the baseline) of approximately the given value.
font_size = 18; // [5:0.5:50]
// The name of the font that should be used. This can also include a style parameter
font_type = "Ecolier\\_court:style=Regular";
// The vertical alignment for the text.
font_valign = "center"; // [top, center, baseline, bottom]
// Factor to increase/decrease the character spacing. The default value of 1 results in the normal spacing for the font, giving a value greater than 1 causes the letters to be spaced further apart.
font_spacing = 1; // [0:0.1:2]
// Direction of the text flow.
font_direction = "ltr"; // [ltr:left-to-right, rtl:right-to-left, ttb:top-to-bottom, btt:bottom-to-top]
// The language of the text
font_language = "en";
// The script of the text
font_script = "latin";

/* [Mug] */
// nutella glass scale: grow nutella glass to better fit in
nutellaGlassScale = 1.01; // [0.99:1.05]

// Number of block
numberOfBlock = 6; // [0:none, 3:3, 4:4, 5:5, 6:6]


/* [Animation] */
// rotating animation
animation_rotation = false;

$fn = 200;

// cut the mug in quarter and display the nutella glass
debug = false;

/* [Hidden] */
is_animated = animation_rotation;
$vpt = is_animated ? [0, 0, 0] : [];
$vpr = is_animated ? [60, 0, animation_rotation ? (365 * $t) : 45] : []; // animation rotate around the object
$vpd = is_animated ? 500 : [];

font_option = object(size=font_size, font=font_type, valign=font_valign, halign="center", spacing=font_spacing, direction=font_direction, language=font_language, script=font_script);

if (debug) {
  difference() {
    tonneau_mug(texte, text_height, text_boldness, font_option, with_mountains);
    translate([-10, -200, 0])
      cube(200);
  }
} else {
  tonneau_all(texte, text_height, text_boldness, font_option, with_mountains);
}

module tonneau_all(texte, text_height, text_boldness, opt, with_mountains) {
  tonneau_mug(texte, text_height, text_boldness, opt, with_mountains);
}

module tonneau_mug(texte, text_height, text_boldness, opt, with_mountains) {
  difference() {
    union() {
      tonneau(texte, text_height,text_boldness, opt, with_mountains);
      translate([50, 0, 40])
        bigHandle(80);
    }
    translate([0, 0, 5]) {
      scale(1.01) {
        if (debug) {
          #nutellaGlass(plain = true, nbBlock = numberOfBlock);
        } else {
          nutellaGlass(plain = true, nbBlock = numberOfBlock);
        }
      }
    }
  }
}

module tonneau(texte, text_height,text_boldness, opt, with_mountains) {
  intersection() {
    union() {
      barrel();
      mot(texte, text_height, text_boldness, opt);
      if (with_mountains)
        montagnes();
    }
    color("red")
      cylinder(r=43, h=100);
  }
}

module montagnes() {
  rotate([0,0,180])
    translate([0, 50, 35])
      rotate([90,0,0])
        linear_extrude(50, scale=0)
          scale(0.25)
            translate([-130, 0])
              import("montagnes.svg");
}

module mot(texte, text_height, text_boldness, opt) {
  mirror([1,0,0])
    translate([0, 50, text_height])
      rotate([90,0,0])
        linear_extrude(50, scale=[0,1])
          offset(text_boldness)
            text(text=texte, size=opt.size, font=opt.font, halign=opt.halign, valign=opt.valign, spacing=opt.spacing, direction=opt.direction, language=opt.language, script=opt.script);
}

module barrel() {
  difference() {
    union() {
      scale([1, 1, 0.84]) // scale tho the mug
        translate([0, 0, -2]) // strip bottom of the barrel to make it flat
          translate([-127, -127, 0]) // center the model
            import("cupbarrel.stl");
      cylinder(r = 38, h = 100); // make barrel full
    }
    translate([0, 0, 92 + 100 - 10])
      cube(200, center = true); // strip top of the barrel
    translate([0, 0, -100])
      cube(200, center = true); // strip bottom of the barrel
  }
}
