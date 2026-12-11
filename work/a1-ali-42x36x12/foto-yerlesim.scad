// Equipment clearance study in millimeters. No printable parts.
// Set layout to "B" to inspect the charging equipment arrangement.
layout = "A"; // [A,B]
show_lid = false;

case_size = [385, 310, 107];
drone_size = [382.8, 167.3, 87.5];
guard_radius = drone_size.y / 2;
guard_edge = (case_size.x - drone_size.x) / 2;
drone_y = 140.7;
base_allowance = 2;
lid_allowance = 5;

goggles = [174, 106, 92];
remote = [152, 117, 64.5];
grip = [45, 143, 72.5]; // Narrow-side orientation, to check with the physical grip.
bank = [131, 54, 50.8];
bank_plug = 20; // Example allowance before measuring the selected cables.
hub_loaded = [137, 60, undef]; // Photo estimate in XY. Loaded height is unmeasured.

items_a = [
    ["Vision", [209, 28], goggles, "#A6D9CD"],
    ["Twin-stick remote", [50, 5], remote, "#A6D9CD"],
    ["Grip", [2, 2], grip, "#ADBEDC"]
];
items_b = [
    ["Vision", [160, 12], goggles, "#A6D9CD"],
    ["Grip", [338, 2], grip, "#ADBEDC"],
    ["Hub with 2+1 batteries, XY only", [2, 2], hub_loaded, "#EDBE77"],
    ["PB721", [2, 82], bank, "#EDBE77"],
    ["PB721 plugs, placeholder", [2 + bank.x, 82], [bank_plug, bank.y, undef], "#F1D9AC"]
];

module outline(at_z) {
    translate([0, 0, at_z]) linear_extrude(0.6) difference() {
        square([case_size.x, case_size.y]);
        translate([1, 1]) square([case_size.x - 2, case_size.y - 2]);
    }
}

module drone_contour() {
    for (x = [guard_edge + guard_radius, case_size.x - guard_edge - guard_radius])
        translate([x, drone_y + guard_radius]) circle(r = guard_radius, $fn = 192);
    translate([157, drone_y + 14]) square([71, 140]);
}

module item_box(item) {
    size = item[2];
    // A thin plate marks an XY estimate when Z has not been measured.
    height = is_undef(size.z) ? 0.8 : size.z;
    color(item[3], 0.85) translate([item[1].x, item[1].y, base_allowance])
        cube([size.x, size.y, height]);
}

echo("Nominal drone width clearance per side, mm", guard_edge);
echo("Nominal clearance above drone after bottom/lid allowances, mm",
    case_size.z - base_allowance - lid_allowance - drone_size.z);
color("#43536B") outline(0);
if (show_lid) color("#43536B", 0.55) outline(case_size.z);
color("#88B8EA", 0.85) translate([0, 0, base_allowance])
    linear_extrude(drone_size.z) drone_contour();
for (item = layout == "B" ? items_b : items_a) item_box(item);
