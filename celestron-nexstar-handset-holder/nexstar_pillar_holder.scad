// mm; print upright, floor on bed. +Y faces away from pillar.
R=100; inside_width=110; inside_depth=45; wall=4; height=105; floor=5; tie_width=9; tie_thickness=3;
W=inside_width+2*wall; back=R-sqrt(R*R-pow(W/2,2))+6; front=back+inside_depth+wall;
module pillar(){translate([0,-R,-1]) cylinder(r=R,h=height+2,$fn=240);}
module body(){difference(){translate([-W/2,-25,0]) cube([W,front+25,height]);pillar(); // curved back
translate([-inside_width/2,back,floor]) cube([inside_width,inside_depth,height]);
// open front center, retain side lips and bottom sill
translate([-inside_width/2+13,back+inside_depth-1,24]) cube([inside_width-26,wall+2,height]);
// horizontal cable tie tunnels through rear saddle, accessible at sides
for(z=[18,82]) translate([-W/2-1, back-5,z]) cube([W+2,tie_thickness,tie_width]);
// drainage holes
for(x=[-32,0,32]) translate([x,back+inside_depth/2,-1]) cylinder(d=7,h=floor+2,$fn=32);
}}
body();
