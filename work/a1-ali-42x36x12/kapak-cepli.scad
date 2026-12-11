// mm. Closed-case clearance study. Not a production STL.
explode = 0; // Set to 65 for exploded view.
case_h = 107;
guard_left = 45.5; // Maximum assumed height from case floor, includes pad
guard_right = 45.5; // Replace with measurement
hub_h = 93; // Loaded height unknown
back_pad = 2;
pocket_fabric = 1; // Includes seam only if it actually measures 1 mm
air = 2;
function pouch_bottom(h) = case_h-back_pad-h-pocket_fabric;
assert(guard_left+air <= pouch_bottom(56.5));
assert(guard_right+air <= pouch_bottom(27.2));
assert(hub_h+3+2 <= case_h);
module block(p,s,c){color(c) translate(p) cube(s);}
module pouch(x,y,w,d,h,c){
    z=pouch_bottom(h)+explode;
    block([x-1,y-1,z],[w+2,d+2,pocket_fabric],"#57768A");
    block([x,y,z+pocket_fabric],[w,d,h],c);
}
color("#69849A") linear_extrude(0.5) difference(){square([385,310]);translate([1,1])square([383,308]);}
for(i=[0:1]) {
    x=[84.75,300.25][i];
    block([x-28,278.5,0],[56,23,2],"#537A80");
    color("#A6C5E1",0.55) translate([x,224.35,3])
        cylinder(r=83.65,h=[guard_left,guard_right][i]-3,$fn=128);
}
block([157,154.7,3],[71,140,87.5],"#85B2D9");
block([2,2,3],[137,60,hub_h],"#D8A469");
block([2,79,3],[131,54,50.8],"#D8A469");
block([160,12,3],[174,106,92],"#86BCA6");
block([337.4,2,3],[45,143,72.5],"#A3B3D1");
// Port reservations: no equipment in these volumes.
block([139,18,3],[20,24,12],"#F5DAB1");
block([133,80,3],[20,52,16],"#F5DAB1");
pouch(3,166.5,152,117,56.5,"#69A6AD");
for(y=[171,226]) pouch(247,y,89.6,50.8,27.2,"#E3BC76");
pouch(343,182,38,84,12,"#85B69F");
// 01 is a real independent base holder above PB; attach the shelf to the case.
block([5,74.5,55.8],[124,63,3],"#628C91");
block([26.5,80.75,58.8],[82.3,50.5,2],"#739BA8");
block([24,83.15,61.8],[87.3,45.7,34.5],"#69B098");
// The loop and the cable extend from the SAME short end; shared 30 mm reserve.
block([111.3,90,62],[30,32,26],"#F4D3A8");
echo("guard ceilings",pouch_bottom(56.5)-air,pouch_bottom(27.2)-air);
