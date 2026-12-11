// Antigravity A1 / VEVOR YF-4636 / UGREEN PB721
// All dimensions are millimetres. Select part 0 through 6 to export an STL.
// Part 7 is an assembled view. Part 8 is an exploded view.

part = 7;
$fn = 36;

case_inside = [460, 360, 130];
case_inset = 4;
corner_radius = 20;
seam = 1;
insert_width = case_inside.x - 2 * case_inset;
insert_depth = case_inside.y - 2 * case_inset;

base_height = 2.4;
wall = 2;
back_seam_x = 206;
front_seam_x = 183.5;
row_seam_y = 181;

battery_inner = [55, 94];
bank_inner = [57, 134];
bank_port_room = 30;
hub_inner = [138, 117];
hub_case_height_limit = 115; // Approximate net height after the insert and padding.
hub_cable_opening = 52; // Open rim segment on the connector side.

cover_height = 3.6;
cover_seat = 30.5;
cover_hole = 3.4;
insert_diameter = 4.5; // Adjust to the specific M3 heat-set insert.
insert_depth_mm = 5.5;
pin_diameter = 4;
pin_height = 2.6;

rear_left = [0, 0, back_seam_x, row_seam_y];
rear_right = [back_seam_x + seam, 0,
              insert_width - back_seam_x - seam, row_seam_y];
front_left = [0, row_seam_y + seam, front_seam_x, insert_depth - row_seam_y - seam];
front_right = [front_seam_x + seam, row_seam_y + seam,
               insert_width - front_seam_x - seam, insert_depth - row_seam_y - seam];

left_cover = [7, 8, 174, 148];
right_cover = [219, 8, 168, 148];
left_screws = [[15, 17], [172, 147]];
left_pins = [[172, 17], [15, 147]];
right_screws = [[227, 17], [379, 147]];
right_pins = [[379, 17], [227, 147]];

assert(insert_width >= 450 && insert_depth >= 350,
       "Measured case is too small for the current pocket coordinates.");
assert(case_inside.z >= hub_case_height_limit + base_height + 5,
       "Measured case depth leaves too little hub clearance.");
assert(bank_inner.x >= 54.4 && bank_inner.y >= 131.4, "Power bank pocket is too small for PB721.");
assert(bank_port_room >= 24, "Allow for plug bodies and cable bend.");
assert(392.5 + bank_inner.x + wall <= insert_width, "Power bank pocket exceeds the floor.");
assert(310.5 + hub_inner.x <= insert_width, "Hub pocket exceeds the floor.");
assert(232 + hub_inner.y <= insert_depth, "Hub pocket exceeds the front edge.");

module rounded(rect, radius) {
    translate([rect.x, rect.y])
        hull()
            for (x = [radius, rect[2] - radius], y = [radius, rect[3] - radius])
                translate([x, y]) circle(r = radius);
}

module plate(rect, radius, height, bottom = 0) {
    translate([0, 0, bottom]) linear_extrude(height) rounded(rect, radius);
}

module cropped(region) {
    intersection() {
        children();
        translate([region.x, region.y, -0.1])
            cube([region[2], region[3], 60]);
        plate([0, 0, insert_width, insert_depth], corner_radius, 60, -0.1);
    }
}

module pocket(rect, height, radius = 5) {
    difference() {
        plate([rect.x - wall, rect.y - wall, rect[2] + 2 * wall, rect[3] + 2 * wall],
              radius + wall, height, base_height - 0.15);
        plate(rect, radius, height + 0.5, base_height - 0.25);
        children();
    }
}

module wall_gap(x, y, width, length, bottom = base_height - 0.2) {
    translate([x, y, bottom]) cube([width, length, 60]);
}

module cable_slot(x, y, width, length) {
    plate([x, y, width, length], 1.5, base_height + 0.4, -0.2);
}

module foot(x, y, width, length) {
    plate([x, y, width, length], 1, 4.2, base_height - 0.2);
}

module cable_channel(start_x, end_x, exits) {
    foot(start_x, 163, end_x - start_x, 2);
    difference() {
        foot(start_x, 175, end_x - start_x, 2);
        for (exit = exits) wall_gap(exit, 172, 18, 10);
    }
}

module rear_mounts(screws, pins) {
    difference() {
        union() {
            for (point = concat(screws, pins))
                translate([point.x, point.y, base_height - 0.15])
                    cylinder(h = cover_seat - base_height + 0.15, d1 = 14, d2 = 11);
            for (point = pins)
                translate([point.x, point.y, cover_seat - 0.15])
                    cylinder(h = pin_height + 0.15, d = pin_diameter);
        }
        for (point = screws)
            translate([point.x, point.y, cover_seat - insert_depth_mm])
                cylinder(h = insert_depth_mm + 0.2, d = insert_diameter);
    }
}

module battery_pocket(x, y) {
    pocket([x, y, battery_inner.x, battery_inner.y], 12) {
        wall_gap(x - 3, y + 35, 10, 23);
        wall_gap(x + battery_inner.x - 3, y + 35, 9, 23);
    }
}

module bank_pocket(x, y, coupon = false) {
    length = coupon ? 38 : bank_inner.y;
    pocket([x, y, bank_inner.x, length], 16, 5) {
        wall_gap(x - 1, y + length - 4, bank_inner.x + 2, 10);
        if (coupon) wall_gap(x - 1, y - 4, bank_inner.x + 2, 10);
        if (!coupon) wall_gap(x - 4, y + 53, 11, 26);
    }
    // The port shelf extends under the entire short face, with no vertical cap.
    rail_x = x + bank_inner.x - 2.6;
    foot(rail_x, y + length + 2, 3.5, bank_port_room - 4);
}

module rear_left_tray() {
    cropped(rear_left)
        difference() {
            union() {
                plate(rear_left, 2, base_height);
                rear_mounts(left_screws, left_pins);
                battery_pocket(95, 29);
                pocket([25, 30, 44, 103], 9) wall_gap(22, 61, 14, 28);
                cable_channel(10, 200, [15, 160]);
            }
            cable_slot(44, 160, 22, 4);
            cable_slot(174, 160, 22, 4);
            cable_slot(154, 79, 12, 5);
        }
}

module rear_right_tray() {
    cropped(rear_right)
        difference() {
            union() {
                plate(rear_right, 2, base_height);
                rear_mounts(right_screws, right_pins);
                battery_pocket(254, 29);
                pocket([321, 38, 41, 85], 10) wall_gap(356, 68, 12, 28);
                bank_pocket(392.5, 13);
                cable_channel(209, 389, [226, 317, 362]);
            }
            cable_slot(408, 41, 23, 4);
            cable_slot(408, 116, 23, 4);
            cable_slot(406, 169, 27, 7);
            cable_slot(333, 162, 20, 5);
        }
}

module front_left_tray() {
    cropped(front_left)
        difference() {
            union() {
                plate(front_left, 2, base_height);
                pocket([6, 187, 175.5, 109.5], 21, 13) {
                    wall_gap(75, 287, 34, 16);
                    wall_gap(75, 178, 34, 16);
                }
                pocket([10, 302, 149, 47], 18, 8) {
                    wall_gap(148, 310, 20, 28);
                    wall_gap(58, 295, 26, 14);
                }
            }
            cable_slot(32, 215, 5, 22);
            cable_slot(150, 215, 5, 22);
            cable_slot(151, 314, 25, 6);
        }
}

module front_right_tray() {
    cropped(front_right)
        difference() {
            union() {
                plate(front_right, 2, base_height);
                pocket([187, 187, 120, 158], 20, 12) {
                    wall_gap(227, 178, 39, 17);
                    wall_gap(239, 335, 34, 17);
                }
                // Vision battery stands on its narrow edge. USB-C end faces left.
                pocket([323, 185, 95, 38], 12, 5) {
                    wall_gap(315, 194, 17, 21);
                    wall_gap(363, 216, 28, 13);
                }
                // The hub wing on the right is open for a low-profile plug.
                pocket([310.5, 232, hub_inner.x, hub_inner.y], 15, 8) {
                    wall_gap(417, 265, 41, hub_cable_opening);
                    wall_gap(354, 223, 52, 18);
                }
            }
            cable_slot(194, 257, 5, 22);
            cable_slot(302, 257, 5, 22);
            cable_slot(323, 193, 6, 22);
            cable_slot(366, 228, 28, 5);
            cable_slot(366, 343, 28, 5);
            cable_slot(430, 195, 13, 5);
        }
}

module storage_cover(rect, screws, pins, pad_x, strap_x) {
    difference() {
        plate(rect, 8, cover_height);
        for (point = screws) {
            translate([point.x, point.y, -0.1])
                cylinder(h = cover_height + 0.2, d = cover_hole);
            translate([point.x, point.y, cover_height - 1.8])
                cylinder(h = 1.9, d1 = cover_hole, d2 = 6.8);
        }
        for (point = pins)
            translate([point.x, point.y, -0.1])
                cylinder(h = cover_height + 0.2, d = pin_diameter + 0.7);
        for (y = [53, 96])
            plate([strap_x, y, 4, 25], 1.5, cover_height + 0.3, -0.15);
        for (y = [50, 107])
            plate([pad_x, y, 16, 18], 3, 0.65, cover_height - 0.55);
        // Rounded vents stay away from the mounting and foam-pad zones.
        for (x = pad_x > rect.x + rect[2] / 2
                 ? [rect.x + 29, rect.x + 67, rect.x + 105]
                 : [rect.x + 42, rect.x + 80, rect.x + 118],
             y = [rect.y + 32, rect.y + 59, rect.y + 86, rect.y + 113])
            plate([x, y, 23, 7], 3, cover_height + 0.3, -0.15);
    }
}

module fit_gauge() {
    difference() {
        union() {
            plate([0, 0, 132, 103], 5, base_height);
            battery_pocket(6, 4);
            bank_pocket(70, 16, true);
            plate([129, 48, 12, 10], 2, base_height);
            difference() {
                plate([138, 0, hub_inner.x + 4, hub_inner.y + 4], 10, 7);
                plate([140, 2, hub_inner.x, hub_inner.y], 8, 7.3, -0.15);
                wall_gap(140 + hub_inner.x - 3, 37, 9, hub_cable_opening, -0.15);
            }
        }
        cable_slot(85, 75, 26, 5);
    }
}

module assembly(explode = 0) {
    color("#365365") rear_left_tray();
    color("#365365") rear_right_tray();
    color("#365365") front_left_tray();
    color("#365365") front_right_tray();
    color("#83aaa2") translate([0, 0, cover_seat + explode])
        storage_cover(left_cover, left_screws, left_pins, 160, 151);
    color("#83aaa2") translate([0, 0, cover_seat + explode])
        storage_cover(right_cover, right_screws, right_pins, 221, 240);
}

if (part == 0) fit_gauge();
else if (part == 1) rear_left_tray();
else if (part == 2) translate([-rear_right.x, -rear_right.y]) rear_right_tray();
else if (part == 3) translate([-front_left.x, -front_left.y]) front_left_tray();
else if (part == 4) translate([-front_right.x, -front_right.y]) front_right_tray();
else if (part == 5) translate([-left_cover.x, -left_cover.y])
    storage_cover(left_cover, left_screws, left_pins, 160, 151);
else if (part == 6) translate([-right_cover.x, -right_cover.y])
    storage_cover(right_cover, right_screws, right_pins, 221, 240);
else if (part == 7) assembly();
else if (part == 8) assembly(49);
else assert(false, "Select part 0 through 8.");
