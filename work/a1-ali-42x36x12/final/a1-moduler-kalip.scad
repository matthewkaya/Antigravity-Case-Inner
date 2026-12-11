// Antigravity A1, AliExpress item 1005012086329875, 420 x 360 x 120 mm variant.
// Entries 1–11 export individual STL files. A and B show nominal mounting positions.
part = 1; // [1:Vision battery,2:Drone pads pair,3:Goggles,4:Grip,5:Remote,6:Power bank,7:Loaded hub,8:Spare batteries,9:Remote bridge,10:Accessory tray,11:Cable comb,12:Layout A,13:Layout B]
$fn = 40;

case_inner = [385, 310, 107];
drone_width = 382.8;
drone_height = 87.5;
base = 2;
wall = 1.6;
clearance = 0.8;
strap_width = 16.5;
strap_slot = 3.2;
hub_length = 137;
hub_width = 60;
remote_height_without_sticks = 56.5;
bridge_clearance = 62.5;
bridge_top = 3;

module rounded(w, d, r) {
    hull() for (x = [r - w/2, w/2 - r], y = [r - d/2, d/2 - r])
        translate([x,y]) circle(r = r);
}

module plate(w, d, r, height, x = 0, y = 0, z = 0) {
    translate([x,y,z]) linear_extrude(height) rounded(w,d,r);
}

// Short, padded stops on both long sides. Both USB ends remain open.
module open_cradle(length, width, lip_height, station, stop_length) {
    outer = width + 2 * (clearance + wall);
    deck = length - 5;
    slot_y = width/2 - 2.4;
    difference() {
        union() {
            plate(deck, outer, 3.2, base);
            for (x = [-station,station], side = [-1,1])
                plate(stop_length, wall, wall/2, lip_height,
                    x, side * (width/2 + clearance + wall/2), base - 0.05);
        }
        for (side = [-1,1])
            plate(strap_width, strap_slot, 1.2, base + 0.2, 0, side * slot_y, -0.1);
        for (x = [-deck/4,deck/4])
            plate(deck/4, max(9,width-20), 2, base + 0.2, x, 0, -0.1);
    }
}

module vision_battery() {
    open_cradle(87.3,45.7,8,23,15);
}

module drone_pad() {
    difference() {
        plate(56,23,4,base);
        for (x = [-17,17]) plate(5,14,1.8,base+0.2,x,0,-0.1);
    }
}

module drone_pad_pair() {
    for (y = [-15,15]) translate([0,y]) drone_pad();
}

module spare_batteries() {
    // Each battery has its own cradle and strap. Both terminal ends are accessible.
    for (y = [-28.5,28.5]) translate([0,y]) open_cradle(89.6,50.8,10,24,17);
    plate(8,10,2,base);
}

module power_bank() { open_cradle(131,54,10,37,18); }
module loaded_hub() { open_cradle(hub_length,hub_width,6,39,17); }
module goggles() { open_cradle(174,106,9,52,24); }
module grip() { open_cradle(143,45,7,43,20); }
module remote() { open_cradle(152,117,9,46,24); }

module remote_bridge_in_case() {
    width_inside = 153.2;
    leg = 2.4;
    shelf_width = width_inside + 2*leg;
    shelf_depth = 102;
    difference() {
        union() {
            plate(shelf_width,shelf_depth,2.4,bridge_top,0,0,bridge_clearance);
            for (side = [-1,1])
                translate([side*(width_inside/2+leg/2),0,0])
                    plate(leg,shelf_depth-1,leg/2,bridge_clearance+0.1);
        }
        for (x = [-47,47], y = [-19,19])
            plate(strap_width,strap_slot,1.2,bridge_top+0.2,x,y,bridge_clearance-0.1);
        for (x = [-36,0,36]) plate(24,67,4,bridge_top+0.2,x,0,bridge_clearance-0.1);
    }
}

module remote_bridge_for_print() {
    translate([0,0,bridge_clearance+bridge_top]) rotate([180,0,0]) remote_bridge_in_case();
}

module accessory_tray() {
    difference() {
        plate(84,38,4,10);
        plate(80,34,3,9,0,0,2);
        plate(20,8,2.5,8,0,18,4);
        for (y = [-11,11]) plate(strap_width,strap_slot,1.2,base+0.2,0,y,-0.1);
    }
}

module cable_comb() {
    difference() {
        plate(34,14,2.2,6);
        for (x = [-10.5,-3.5,3.5,10.5])
            translate([x,0,5.2]) {
                rotate([90,0,0]) cylinder(h = 15, d = 4.8, center = true);
                translate([-2.4,-7.5,0]) cube([4.8,15,2]);
            }
    }
}

module case_outline() {
    color("#718193") linear_extrude(0.7) difference() {
        square([case_inner.x,case_inner.y]);
        translate([1,1]) square([case_inner.x-2,case_inner.y-2]);
    }
}

module drone_projection() {
    r = 83.65;
    center = case_inner.x/2;
    delta = drone_width/2-r;
    color("#8AB9EC",0.46) translate([center,224.35,base+1]) linear_extrude(drone_height) {
        for (side = [-1,1]) translate([side*delta,0]) circle(r=r,$fn=160);
        translate([0,0.35]) square([71,140],center=true);
    }
    color("#435D78") for (x = [84.75,300.25]) translate([x,290]) drone_pad();
}

module layout_a() {
    color("#517BA6") {
        translate([129.5,63.5]) remote();
        translate([25.1,73.5]) rotate([0,0,90]) grip();
        translate([296,81]) goggles();
    }
    color("#739B98",0.72) translate([129.5,63.5]) remote_bridge_in_case();
    color("#399989") {
        translate([108,63.5,bridge_clearance+bridge_top]) vision_battery();
        translate([174,63.5,bridge_clearance+bridge_top]) rotate([0,0,90]) accessory_tray();
    }
}

module layout_b() {
    color("#517BA6") {
        translate([247,65]) goggles();
        translate([359.9,73.5]) rotate([0,0,90]) grip();
    }
    color("#DA9C53") {
        translate([70.5,32]) loaded_hub();
        translate([67.5,109]) power_bank();
    }
}

assert(bridge_clearance >= base + 1 + remote_height_without_sticks + 1);
assert(bridge_clearance + bridge_top + base + 1 + 34.5 + 3 <= case_inner.z);
assert(case_inner.x - drone_width > 0);

if (part == 1) vision_battery();
else if (part == 2) drone_pad_pair();
else if (part == 3) goggles();
else if (part == 4) grip();
else if (part == 5) remote();
else if (part == 6) power_bank();
else if (part == 7) loaded_hub();
else if (part == 8) spare_batteries();
else if (part == 9) remote_bridge_for_print();
else if (part == 10) accessory_tray();
else if (part == 11) cable_comb();
else if (part == 12 || part == 13) {
    case_outline();
    drone_projection();
    if (part == 12) layout_a(); else layout_b();
} else assert(false, "Select part 1 through 13.");
