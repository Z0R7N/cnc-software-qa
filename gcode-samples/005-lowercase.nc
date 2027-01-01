(sample 005: lowercase commands, spaces between words)
(expected: right triangle (0,0) - (20,0) - (20,20) - (0,0) at Z=-1)
g21
g90
g17
g94
g0 x0 y0 z5
g1 z-1 f100
g1 x20 y0 f300
g1 y20
g1 x0 y0
g0 z5
m5
m30
