(sample 009: G20 inch mode)
(expected: right triangle 1 x 1 inch = 25.4 x 25.4 mm, depth 0.05 inch = 1.27 mm)
G20
G90
G17
G94
G0 X0 Y0 Z0.2
G1 Z-0.05 F4
G1 X1 Y0 F12
G1 Y1
G1 X0 Y0
G0 Z0.2
M5
M30
