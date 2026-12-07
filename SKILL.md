---
name: forma-skill
description: Model 3D parts with Forma (wrong-nebula/forma) using tested recipes. Use when an agent must make a vase, flange, enclosure, gear, hex nut, bolt, pipe tee or a simple house as watertight 3D and export .glb, .stl, .3mf or a PNG preview. Covers Forma-Pipe patterns, pitfalls and a verify loop.
license: MIT
compatibility: Requires Node.js 18+ and network access (npx fetches forma-3d from npm on first run).
metadata:
  author: craftlab-ai
  version: "0.1.0"
---

# Forma Skill

Forma is a pure-Rust 3D modeling engine for agents. This skill does not replace Forma's own docs. It gives you recipes that were run and checked, and the mistakes that cost a turn.

## Run it

No install, but you need Node.js 18+ (npx downloads `forma-3d` on first run):

    npx -y forma-3d eval --strict --out part.glb --render part.png < part.forma

Language reference (short): `npx -y forma-3d spec`

## Loop

1. Start the file with `units("mm")`. Default unit is metres.
2. Write the whole part in one script. Name every part.
3. Run with `--strict`. A non-watertight result is rolled back.
4. Read the summary line. You want `WT=ok NM=0`. Check `size=` against what you asked for.
5. Render once (`--render`), look at the PNG, then export.
6. More than one named part: pass `--scene` or only the last part is exported.

## Recipes

Open the file in `examples/` and adapt the numbers.

| Part | File | Ops used |
|---|---|---|
| Vase | examples/vase.forma | revolve, shell |
| Flange plate | examples/flange.forma | box, cut with `at=[...]` |
| Enclosure | examples/enclosure.forma | box, bevel(vertical), shell |
| Spur gear | examples/gear.forma | gear |
| Hex nut | examples/hexnut.forma | cyl(segs=6), cut |
| Bolt | examples/bolt.forma | cyl, thread, add |
| Pipe tee | examples/pipe_tee.forma | pipe, rot, add |
| House | examples/house.forma | box, shell, loft |

## Pitfalls (each one hit while testing)

- `thread(r_minor, r_major, pitch, turns)`: the smaller radius goes first. Reversed, it fails with `thread requires 0 < r_minor < r_major`.
- Rotate a part with the `| rot(rx, ry, rz)` op. Method syntax like `pipe(...).rot(...)` does not parse.
- Hex shapes: `cyl(r, h, segs=6)`.
- Select edges and faces with names (`vertical`, `top_rim`, `top`, `sides`). Never guess vertex indices.
- Several parts, one file: `--scene`. Do not `add` parts together just to preview them.
- Start helper cutters with `_` so they stay out of exports.
- Faceted STEP only: no true cylinders or NURBS. Say so if the user needs CAD-grade STEP.

## Done check

Report the unit, the final `size=`, `WT=ok NM=0`, and the files written. If you could not see the render, say so.
