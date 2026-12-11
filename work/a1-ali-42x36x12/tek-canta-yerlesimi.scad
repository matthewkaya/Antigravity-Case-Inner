// Complete two-level layout study, not an STL. Dimensions in millimeters.
// Replace the assumed heights with physical measurements before making supports.
explode = 30;
floor_size = [385,310,107];
equipment_base = 3;
closed_lid_gap = 2;
deck = 3;
equipment_liner = 1;
guard_to_deck = 2;
left_guard_top = 42.5;  // Assumed maximum, measured from the bare case floor.
right_guard_top = 42.5; // Assumed, measured from the bare case floor.
loaded_hub_height = 93; // Working envelope, height with batteries still unmeasured.
remote = [152,117,56.5]; // Sticks removed.
vision_battery = [87.3,45.7,34.5];
vision_position = [24,83.15];
vision_loop_room = 15; // Provisional beyond the body; check the buckle in hand.
vision_plug_room = 20; // Provisional beyond the opposite end; check the cable.
spare = [89.6,50.8,27.2];
bank = [131,54,50.8];
goggles = [174,106,92];
grip = [45,143,72.5];
hub = [137,60,loaded_hub_height];

function maximum_guard_top(load) = floor_size.z - closed_lid_gap
    - equipment_liner - deck - guard_to_deck - load.z;
function deck_bottom(guard_top) = guard_top + guard_to_deck;
function upper_equipment_z(guard_top) = deck_bottom(guard_top) + deck + equipment_liner;
function lid_margin(bottom,size) = floor_size.z - bottom - size.z;

left_deck_z = deck_bottom(left_guard_top);
right_deck_z = deck_bottom(right_guard_top);
bank_deck_z = equipment_base + bank.z + 2;

assert(left_guard_top <= maximum_guard_top(remote), "Insufficient ceiling clearance over the left guard.");
assert(right_guard_top <= maximum_guard_top(spare), "Insufficient ceiling clearance over the right guard.");
assert(lid_margin(equipment_base,hub) >= closed_lid_gap, "Loaded hub exceeds the usable depth.");
assert(lid_margin(bank_deck_z + deck + equipment_base,vision_battery) >= closed_lid_gap,
    "Vision battery over the power bank exceeds the usable depth.");

echo("Maximum top of left guard measured from case floor, mm", maximum_guard_top(remote));
echo("Maximum top of right guard measured from case floor, mm", maximum_guard_top(spare));
echo("Maximum loaded hub height, mm", floor_size.z - equipment_base - closed_lid_gap);

module box(position, size, tone, separation = 0) {
    color(tone) translate(position + [0,0,separation]) cube(size);
}

module floor_outline(at_z) {
    color("#53708C",0.7) translate([0,0,at_z]) linear_extrude(0.65) difference() {
        square([floor_size.x,floor_size.y]);
        translate([1,1]) square([floor_size.x-2,floor_size.y-2]);
    }
}

module guard(x, top) {
    color("#9FC6EA",0.68) translate([x,224.35,equipment_base])
        cylinder(r=83.65,h=top-equipment_base,$fn=120);
}

floor_outline(0);
guard(84.75,left_guard_top);
guard(300.25,right_guard_top);
box([157,154.7,equipment_base],[71,140,87.5],"#80ABD5");

box([2,2,equipment_base],hub,"#E7AE65");
box([2,79,equipment_base],bank,"#D69158");
box([139,19,equipment_base],[20,22,10],"#F4D3A8");
box([133,79,equipment_base],[20,54,18],"#F4D3A8");
box([160,12,equipment_base],goggles,"#A5D5C6");
box([337.4,2,equipment_base],grip,"#A7B9DE");

box([1,164,left_deck_z],[155,122,deck],"#628C91",explode);
box([3,166.5,upper_equipment_z(left_guard_top)],remote,"#70A8AF",explode);

box([244,166,right_deck_z],[137,114,deck],"#628C91",explode);
for (y = [171,226])
    box([247,y,upper_equipment_z(right_guard_top)],spare,"#DEB275",explode);
box([343,182,upper_equipment_z(right_guard_top)],[38,84,12],"#78B19E",explode);

box([5,74.5,bank_deck_z],[124,63,deck],"#628C91",explode);
vision_z = bank_deck_z + deck + equipment_base;
box([vision_position.x,vision_position.y,vision_z],vision_battery,"#6CB599",explode);
box([vision_position.x-vision_loop_room,vision_position.y+12,vision_z],
    [vision_loop_room,21,10],"#E1C69A",explode);
box([vision_position.x+vision_battery.x,vision_position.y+11,vision_z],
    [vision_plug_room,23,10],"#F4D3A8",explode);

// The upper rectangles reserve tray surfaces only. Load-bearing attachment points
// depend on the real lid, sidewall profile and closed height.
