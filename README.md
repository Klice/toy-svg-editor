# toy-svg-editor

Standalone Next.js demo app for the [`cone-editor`](https://github.com/Klice/toy-editor) React component library. Use it to interactively tweak a toy's shape, stroke, and fill color, then copy the generated SVG to the clipboard.

It exists so the component can be built, demoed, and shared without any extra dependencies from the larger Toy Gallery app.

## Stack

- Next.js 16 (App Router, static export)
- React 19.2
- Tailwind CSS 4
- `cone-editor` — pulled from GitHub as `"cone-editor": "github:Klice/toy-editor"`, so a fresh `npm install` always builds against the editor's `main`
- `react-colorful` — hex color pickers

## Develop

```bash
make install      # or: npm install
make dev          # http://localhost:3000
make lint
make typecheck
make build        # static export to ./out
```

(`make help` prints all targets.)

## Layout

- `app/page.tsx` — the demo UI (color pickers, width/stroke sliders, copy button, the `<ToyEditor />`).
- `app/globals.css` — imports Tailwind and `cone-editor/styles.css`.

## CI

[`.github/workflows/ci.yml`](.github/workflows/ci.yml) runs `lint`, `typecheck`, and `build` on every PR and on pushes to `main`.

## Deploy

Ships as a multi-stage [`Dockerfile`](Dockerfile) — deploy with **Build Pack = Dockerfile**.

`npm ci` in stage 1 fetches `cone-editor` from GitHub directly (the `github:Klice/toy-editor` dep), so the live demo always tracks the editor's `main`. To pin the demo to a specific editor version, replace the `cone-editor` value in `package.json` with `github:Klice/toy-editor#<tag-or-sha>`.
