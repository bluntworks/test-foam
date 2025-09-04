// Parametric Nozzle Model
// All dimensions in millimeters

// Nozzle parameters
inlet_diameter = 20;      // Inlet diameter
outlet_diameter = 8;      // Outlet diameter  
nozzle_length = 50;       // Total length of nozzle
wall_thickness = 2;       // Wall thickness

// Resolution
$fn = 100;                // Number of facets for smooth curves

// Create the nozzle
module nozzle() {
    difference() {
        // Outer shell
        cylinder(h = nozzle_length, 
                r1 = (inlet_diameter + wall_thickness*2)/2, 
                r2 = (outlet_diameter + wall_thickness*2)/2);
        
        // Inner cavity (hollow core)
        translate([0, 0, -1])
            cylinder(h = nozzle_length + 2, 
                    r1 = inlet_diameter/2, 
                    r2 = outlet_diameter/2);
    }
}

// Generate the nozzle
nozzle();

// Optional: Add a flange at the inlet
module nozzle_with_flange() {
    union() {
        // Main nozzle
        nozzle();
        
        // Inlet flange
        difference() {
            cylinder(h = 3, r = (inlet_diameter + wall_thickness*2)/2 + 8);
            translate([0, 0, -1])
                cylinder(h = 5, r = inlet_diameter/2);
        }
    }
}

// Uncomment to use nozzle with flange instead
// nozzle_with_flange();