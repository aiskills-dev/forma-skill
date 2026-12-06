# Pitfalls

Each entry was hit while testing with `forma-3d` from npm, 2026-12-06.

| Symptom | Cause | Fix |
|---|---|---|
| `thread requires 0 < r_minor < r_major` | Radii in the wrong order | `thread(r_minor, r_major, pitch, turns)` |
| `unexpected character '.'` | Method call like `pipe(...).rot(...)` | Use the op: `pipe(...) \| rot(90, 0, 0)` |
| Only one part in the export | Several named parts, no `--scene` | Add `--scene` |
| Part is the wrong size | Default unit is metres | Start with `units("mm")` |
| Hex nut looks round | Default 32 segments | `cyl(r, h, segs=6)` |
| Result rejected | `--strict` rolled back a non-watertight shape | Read the error line, simplify the last op |
