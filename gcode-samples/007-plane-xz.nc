(sample 007: arc in G18 XZ plane)
(expected: semicircle X0->X20, radius 10, in XZ plane at Y=0)
G21
G90
G94
G17
G0 X0 Y0 Z0
G18
G3 X20 Z0 I10 K0 F300
G17
G0 Z5
M30
