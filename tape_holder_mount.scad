// Tape roll holder / clothing hanger mount.
// Designed for a roll with:
//   - 26.5 mm inner diameter
//   - 26.5 mm width / height
//   - about 50 mm outer diameter
//
// Print upright with the base on the bed.

$fn = 96;

// Tape measurements
tape_inner_diameter = 26.5;
tape_outer_diameter = 50;     // Reference only; not required by the holder body.
tape_width = 26.5;

// Fit
post_diameter_clearance = 1.0; // Total diameter clearance from the tape core.
post_diameter = tape_inner_diameter - post_diameter_clearance;
post_extra_height = 3.5;
post_height = tape_width + post_extra_height;

// Base
base_diameter = 40;
base_height = 5;

// Hanging eyelet
eyelet_hole_diameter = 5;
eyelet_outer_width = 18;      // Keep this under the tape inner diameter.
eyelet_outer_height = 17;
eyelet_thickness = 8;
eyelet_embed_depth = 3;       // How far the eyelet sinks into the top post.

// Edge treatment
edge_chamfer = 0.8;

model();

module model() {
    union() {
        base();
        post();

        translate([0, 0, base_height + post_height - eyelet_embed_depth])
            eyelet();
    }
}

module base() {
    chamfered_cylinder(
        d = base_diameter,
        h = base_height,
        chamfer = edge_chamfer
    );
}

module post() {
    translate([0, 0, base_height])
        chamfered_cylinder(
            d = post_diameter,
            h = post_height,
            chamfer = edge_chamfer
        );
}

module eyelet() {
    hole_center_z = eyelet_outer_height - eyelet_outer_width / 2;

    difference() {
        rotate([90, 0, 0])
            linear_extrude(height = eyelet_thickness, center = true)
                eyelet_profile(
                    width = eyelet_outer_width,
                    height = eyelet_outer_height
                );

        translate([0, 0, hole_center_z])
            rotate([90, 0, 0])
                cylinder(
                    h = eyelet_thickness + 2,
                    d = eyelet_hole_diameter,
                    center = true
                );
    }
}

module eyelet_profile(width, height) {
    radius = width / 2;
    stem_height = height - radius;

    union() {
        translate([-width / 2, 0])
            square([width, stem_height]);

        translate([0, stem_height])
            circle(r = radius);
    }
}

module chamfered_cylinder(d, h, chamfer) {
    c = min(chamfer, min(h / 3, d / 4));

    cylinder(h = c, d1 = d - 2 * c, d2 = d);

    translate([0, 0, c])
        cylinder(h = h - 2 * c, d = d);

    translate([0, 0, h - c])
        cylinder(h = c, d1 = d, d2 = d - 2 * c);
}
