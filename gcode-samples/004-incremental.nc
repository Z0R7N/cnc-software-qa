(Sample 004: incremental coordinates G91)
(Expected: square 10 x 10 mm starting and ending at X0 Y0)
G21
G90
G17
G94
G0 X0 Y0 Z5
G1 Z-1 F100
G91
G1 X10 Y0 F300
G1 Y10
G1 X-10 Y0
G1 X0 Y-10
G90
G0 Z5
M5
M30
