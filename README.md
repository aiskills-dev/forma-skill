# Forma Skill

**A forma skill for AI coding agents: eight tested recipes that build watertight 3D parts with [Forma](https://github.com/wrong-nebula/forma) in one `npx` command. Works with Claude Code, Codex, Cursor and any agent that reads `SKILL.md`.**

Unofficial. Not affiliated with the Forma project.

Keywords: forma skill, Forma-Pipe, forma 3d, forma MCP, forma CLI, forma-3d npm, headless Blender alternative, 3D modeling for AI agents, B-rep, CSG boolean, bevel, shell, loft, thread, gear, GLB, glTF, STL, 3MF, STEP, CAD, Claude Code skill, Codex skill, Cursor, agent skills.

![vase](assets/vase.png)

| Metric | Value |
|---|---|
| Recipes | 8 (vase, flange, enclosure, gear, hex nut, bolt, pipe tee, house) |
| Strict build (`WT=ok NM=0`) | 8 / 8 |
| Install | none, `npx -y forma-3d` |
| Tested with | `forma-3d` from npm, 2026-12-06 |

---

## Features

- **Recipes that ran.** Each `.forma` file in [`examples/`](examples) was built with `--strict` and returned `WT=ok NM=0`. CI re-runs them on every pull request.
- **Pitfalls with fixes.** Errors seen while testing, each with its cause and the fix: [`docs/pitfalls.md`](docs/pitfalls.md).
- **Shape to op map.** Pick the right Forma op for the shape you want: [`docs/shape-to-op.md`](docs/shape-to-op.md).
- **Short verify loop.** Units first, one script, `--strict`, read the summary line, render once, export.
- **Agent-readable.** `SKILL.md`, `AGENTS.md` and `llms.txt` at the root.

## What is Forma?

[Forma](https://github.com/wrong-nebula/forma) is a headless 3D modeling engine written in Rust, made for AI agents. You describe a part in a short pipe language called Forma-Pipe (for example `box | bevel | shell | cut`) and it exports glTF/GLB, STL, 3MF, STEP and PNG previews, from a CLI, an MCP server or the `forma-3d` npm package. This repo is a skill on top of it: it does not replace Forma and contains none of its code.

## What the skill gives an agent

- A working Forma-Pipe script for common parts (plate with holes, vase, enclosure, gear, hex nut, bolt, pipe tee, house) to copy and adjust.
- The commands to run it with `npx`, the `--strict` check and the `--scene` rule for multi-part files.
- A pitfalls table: errors that cost a turn and how to avoid them.
- A map from shape to Forma op (revolve, shell, bevel, cut, loft, thread, gear, pipe).

## Examples

| Vase | Flange | Enclosure | Gear |
|---|---|---|---|
| ![](assets/vase.png) | ![](assets/flange.png) | ![](assets/enclosure.png) | ![](assets/gear.png) |

| Hex nut | Bolt | Pipe tee | House |
|---|---|---|---|
| ![](assets/hexnut.png) | ![](assets/bolt.png) | ![](assets/pipe_tee.png) | ![](assets/house.png) |

---

## Quickstart

### Option 1: run a recipe

```bash
git clone https://github.com/aiskills-dev/forma-skill.git
cd forma-skill
npx -y forma-3d eval --strict --out vase.glb --render vase.png < examples/vase.forma
```

### Option 2: install the skill

```bash
# Claude Code
git clone https://github.com/aiskills-dev/forma-skill ~/.claude/skills/forma-skill
```

Codex and others: copy `SKILL.md` and `examples/` to where your agent loads skills. Needs Node 18+.

---

## For AI Agents

- **Skill:** [`SKILL.md`](SKILL.md)
- **Agent rules:** [`AGENTS.md`](AGENTS.md)
- **Machine-readable index:** [`llms.txt`](llms.txt)
- **Forma's own skill and docs:** https://github.com/wrong-nebula/forma

Paste into your agent:

```text
Read SKILL.md in this repo, then model a 60x40x30 mm enclosure with rounded corners and export it as enclosure.glb. Check WT=ok NM=0.
```

---

## Repository layout

| Path | What |
|---|---|
| `SKILL.md` | The skill |
| `examples/` | Tested `.forma` recipes |
| `assets/` | Preview renders |
| `docs/` | Pitfalls, shape map, how to add an example |
| `tests/` | `run_examples.sh`, the strict check |
| `.github/workflows/` | CI |

## Documentation

| Goal | Guide |
|---|---|
| Fix an error | [Pitfalls](docs/pitfalls.md) |
| Pick an op for a shape | [Shape to op map](docs/shape-to-op.md) |
| Add an example | [How to add an example](docs/how-to-add-an-example.md) |

## Contributing

One example per pull request: a `.forma` file, a preview PNG, a README row. It must pass `bash tests/run_examples.sh`. See [CONTRIBUTING.md](CONTRIBUTING.md) and [ROADMAP.md](ROADMAP.md).

## Credits and license

Forma is by [wrong-nebula](https://github.com/wrong-nebula/forma) (GPL-3.0). This repo holds scripts written for its public CLI and does not copy its code or docs. Skill text and recipes: MIT, see [LICENSE](LICENSE).
