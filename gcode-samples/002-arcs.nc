(Sample 002: arcs G2/G3, IJK and R forms)
(Expected: full circle R10 at X10 Y0; G2 semicircle above 30..50; G3 semicircle below 60..80)
G21
G90
G17
G94
G0 X0 Y0 Z5
G1 Z-1 F100
G2 X0 Y0 I10 J0 F300
G0 Z5
G0 X30 Y0
G1 Z-1 F100
G2 X50 Y0 R10 F300
G0 Z5
G0 X60 Y0
G1 Z-1 F100
G3 X80 Y0 R10 F300
G0 Z5
M5
M30
