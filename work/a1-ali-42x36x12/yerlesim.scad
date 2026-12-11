// Antigravity A1, AliExpress 42 x 36 x 12 cm, item 1005012086329875.
// Clearance reference in mm. This model contains device envelopes, not trays.
// Update the measured dimensions before designing contact surfaces.

/* [Case] */
case_inner = [385, 310, 107];
corner_radius_assumed = 0; // Set after measuring the case floor.
drone_support_height = 3; // Temporary clearance calculation, not a contact location.
lid_padding = 5;

/* [Measured equipment] */
drone = [382.8, 167.3, 87.5];
goggles = [174, 106, 92];
remote = [152, 117, 64.5];
motion_grip = [143, 45, 72.5];
bank = [131, 54, 50.8];
spare = [89.6, 50.8, 27.2];

/* [Envelope estimates to replace before making trays] */
hub_with_three_batteries = [138, 117, 115]; // Space reserved in the earlier draft, not a measurement.
vision_battery = [95, 38, 50]; // Placeholder from the earlier design with an assumed third dimension.
tools_pouch = [103, 44, 18]; // Provisional storage space for propellers, lanyard and screwdriver.
bank_plug_space = 30;

/* [Display] */
show_case_outline = true;
show_lid_outline = true;
show_unplaced = true;

x = case_inner.x;
y = case_inner.y;
z = case_inner.z;
accessory_y = 171.5;
drone_xy = [(x - drone.x) / 2, 2.5];
bank_side = [bank.z, bank.x, bank.y];

// Air and padding must be added to these dimensions before designing any pocket.
envelopes = [
    ["A1", [drone_xy.x, drone_xy.y, drone_support_height], drone, "#4274AC"],
    ["Vision Goggles", [2, accessory_y, 2], goggles, "#398873"],
    ["Twin-stick controller", [179, accessory_y, 2], remote, "#398873"],
    ["PB721, dry fit only", [333, accessory_y, 2], bank_side, "#DD782B"],
    ["PB721 plug area, conflicts with narrow case", [333, accessory_y + bank_side.y, 2],
        [bank_side.x, bank_plug_space, 20], "#BE3B36"]
];

unplaced = [
    ["Three-battery hub", [x + 25, 3, 0], hub_with_three_batteries, "#B56527"],
    ["Grip Motion Controller", [x + 25, 130, 0], motion_grip, "#62718A"],
    ["Vision battery", [x + 25, 185, 0], vision_battery, "#62718A"],
    ["Spare pack A", [x + 25, 235, 0], spare, "#62718A"],
    ["Spare pack B", [x + 125, 235, 0], spare, "#62718A"],
    ["Spare props, lanyard, tools", [x + 175, 3, 0], tools_pouch, "#62718A"]
];

function inside_case_box(item) = let(far_edge = item[1] + item[2])
    min(item[1]) >= 0 && far_edge.x <= x && far_edge.y <= y && far_edge.z <= z - lid_padding;

module outline(at_z, radius = 0) {
    r = min(max(0, radius), min(x,y) / 2 - 2);
    translate([0, 0, at_z]) linear_extrude(0.7) difference() {
        if (r > 0) offset(r = r, $fn = 40) translate([r,r]) square([x-2*r,y-2*r]);
        else square([x,y]);
        if (r > 1) offset(r = r-1, $fn = 40) translate([r,r]) square([x-2*r,y-2*r]);
        else translate([1,1]) square([x-2,y-2]);
    }
}

module envelope(item) {
    color(item[3], 0.80) translate(item[1]) cube(item[2]);
}

echo("Total nominal drone length clearance (mm)", x - drone.x);
echo("Nominal drone clearance below padded lid (mm)", z - lid_padding - drone_support_height - drone.z);
echo("Nominal Powerbank plug space beyond case wall (mm)", accessory_y + bank_side.y + bank_plug_space - y);

for (item = envelopes) echo(item[0], inside_case_box(item) ? "fits rectangular envelope" : "out of bounds");
if (show_case_outline) color("#8E9CAA") outline(0, corner_radius_assumed);
if (show_lid_outline) color("#B5BDC7", 0.4) outline(z - lid_padding, corner_radius_assumed);

for (item = envelopes) envelope(item);
if (show_unplaced) for (item = unplaced) envelope(item);
