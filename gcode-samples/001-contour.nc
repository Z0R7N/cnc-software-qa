(Sample 001: simple rectangular contour)
(Expected: rectangle 50 x 30 mm at Z = -1, with approach from Z = 5)
G21
G90
G17
G94
T1 M6
S12000 M3
G0 X0 Y0 Z5
G1 Z-1 F100
G1 X50 Y0 F300
G1 Y30
G1 X0 Y30
G1 Y0
G0 Z5
M5
M30
