(sample 008: unsupported commands must not be silently ignored)
(expected: right triangle (0,0)-(20,0)-(20,20)-(0,0); report about G64, G43, M98 expected)
G21
G90
G17
G94
G64
G0 X0 Y0 Z5
G1 Z-1 F100
G43 H1
G1 X20 Y0 F300
G1 Y20
G1 X0 Y0
G49
G0 Z5
M98 P1000
M30
