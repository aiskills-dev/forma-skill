# AGENTS.md

Instructions for AI agents working in this repo or using it.

## Using the skill

1. Read `SKILL.md`.
2. Pick the closest file in `examples/`, copy it, change the numbers.
3. Run `npx -y forma-3d eval --strict --scene --out part.glb --render part.png < part.forma`.
4. Accept the result only with `WT=ok NM=0` and the expected `size=`.

## Changing the repo

- Every example must pass `bash tests/run_examples.sh`.
- Add a preview PNG in `assets/` for each new example and a row in the README.
- Do not copy text from the Forma repo. Link to it.
- Pull requests only. Never push to main.
