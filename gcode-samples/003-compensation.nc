(Sample 003: cutter radius compensation G41/G40)
(Question: does bCNC accept G41 and how does it draw the contour?)
G21
G90
G17
G94
G0 X0 Y0 Z5
G1 Z-1 F100
G41 D1
G1 X50 Y0 F300
G1 Y30
G1 X0 Y30
G1 Y0
G40
G0 Z5
M5
M30
