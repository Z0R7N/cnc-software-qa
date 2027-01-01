# Черновик issue для vlachoudis/bCNC

## Заголовок

Preview silently ignores unsupported G-codes (G41/G42, G43, G64, M98) — no warning to the operator

## Текст

### Summary

When a G-code program contains commands that bCNC does not support, the file is loaded and previewed without any warning: the unsupported lines are silently skipped. The operator may believe the whole program was taken into account.

### Environment

- bCNC 1.0.4 from PyPI
- Windows 11, Python 3.13.17
- No machine connected; preview only (File → Open)

### Steps to reproduce

1. Save the program below as `test.nc`.
2. Open it in bCNC: File → Open.
3. Look at the preview and at the Messages / error area.

```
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
```

### Expected result

The operator gets notified that `G64`, `G43 H1` and `M98 P1000` are not supported / were ignored by the preview (warnings, highlighted lines or a summary count).

### Actual result

The triangle is drawn, all lines stay visible in the G-code panel, and there are no messages or errors.

### Additional case: cutter compensation

The same happens with `G41`/`G42` (cutter radius compensation), which is not in `CNC.gcodes`:

```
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
M30
```

Expected: a warning that cutter compensation is unsupported. Actual: the contour is drawn on the centre line, no shift, no message.

### Analysis hint

`CNC.gcodes` maps `G40` but has no `G41/G42/G43/G64/M98`. Lines rejected by the interpreter are skipped silently while building the preview:

```python
def previewLine(self, line, scope):
    try:
        text = Interpreter.interpret(line, scope)
    except Interpreter.Refused:
        return None
```

### Suggestion

Report skipped lines in the messages area (e.g. "14 lines not supported and not shown in preview"), and/or mark them in the G-code editor. A confirmation before running such a program would also help.

Related: #1047 (G41/G42 not supported), #32 (G-code error handling).
