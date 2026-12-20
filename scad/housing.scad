
tube_r = 10.2/2;
tube_z = tube_r + 4;

wall_width=1.2;
plateau = 14.5;

module models()
{
    translate([0, -8.75])
    color("green")
    import("flex-no-header.stl");
        
   /* color("teal", 0.8)
    translate([0, 0, tube_z])
    rotate([90, 0, 0])
    cylinder(h=35, r=tube_r, center=true, $fn=30);*/
}

 //models();

translate([0, 0, -wall_width])
linear_extrude(wall_width)
difference()
{
    square([plateau+0.02, 34], center=true);

    // switch
    translate([0, 17-6/2])
    square([9,6], center=true);
    
    // SAO header pins
    translate([0, .7])
    for (x = [-1, 0, 1])
    {
        for (y = [0, 1])
        {
            translate([x*2.54, y*-2.54])
            circle(r=.9, $fn=20);
        }
    }
}

// tube_r for IV-3s
// 10.4/2 for 8-segment IV-2 weirdo
// 11.7/2 for Z5900M
module tombstone(radius = tube_r)
{
    translate([0, 9.5, tube_z])
    rotate([90, 0, 0])
    linear_extrude(3)
    difference()
    {
        union()
        {
            circle(d=plateau + 2*wall_width, $fn=50);
            translate([0,-tube_z/2])
            square([plateau + 2* wall_width, tube_z], center=true);
        }

        circle(r=radius + 0.1, $fn=30); // 0.2 for PETG, trying 0.1 for TPU
        
        clearance = 2; //2.4;
        translate([0,clearance/2 - tube_z-0.05])
        square([plateau + 3* wall_width, clearance+0.1], center=true);
        
        
        blocker = (tube_z - clearance)/2 + clearance;
        for (i = [-1, 1])
        {
            translate([i * (plateau + wall_width)/2, blocker/2 - tube_z])
            square([wall_width + 0.1, blocker], center=true);
        }
    }
}


// tombstone();

difference()
{  
    g10_thickness = 0.25; //0.010" is what it says
 
    for (i=[-1, 1])
    {
        translate([i*(plateau + wall_width)/2, 0, tube_z/2-wall_width/2])
        cube([wall_width, 34, tube_z + wall_width], center=true);
    }
    
    //add a piece of g10 to hold the through-hole pins down
#   translate([0, -.5, g10_thickness/2 + 2]) //2.87 empirical
    cube([20, 6, g10_thickness+.5], center=true);
    
    minkowski() {
        tombstone();
        cube([0.2, 0.2, 0.2], center=true);
    }
}

