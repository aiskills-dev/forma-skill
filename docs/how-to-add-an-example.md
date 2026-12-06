# How to add an example

1. Write `examples/<name>.forma`. First line: `units("mm")`.
2. Run `bash tests/run_examples.sh`. It must print `ok` for your file.
3. Render: `npx -y forma-3d eval --strict --render assets/<name>.png < examples/<name>.forma`
4. Add a row to the README table and to `docs/shape-to-op.md`.
5. Open a pull request.
