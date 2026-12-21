# Shoemaking Quote Builder · ARA 3254

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Builds an honest shoemaking quote from materials, bench time and margin.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Builds an honest shoemaking quote from materials, bench time and margin. The demo is offline and deterministic: same input, same output, every time.

- A quote that hides labour teaches the client your time is free.
- Margin is not greed: it pays tool wear, rent and quiet weeks.
- Take the deposit before buying material for a bespoke piece.
- Write what the quote excludes; surprises are what clients remember.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:32540> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Material cost** = `112.0`
- **Bench hours** = `6.0`
- **Hourly rate** = `35.0`
- **Margin (%)** = `30.0`

Outputs:

- **Quote total**: `418.6`
- **Labour**: `210.0`
- **Subtotal before margin**: `322.0`
- **50% deposit**: `209.3`

```console
$ ./bin/ara3254 demo
Shoemaking Quote Builder
{"agent": "ara3254", "name": "Shoemaking Quote Builder", "inputs": [112.0, 6.0, 35.0, 30.0], "result": [418.6, 210.0, 322.0, 209.3]}
$ ./bin/ara3254 calculate 112.0 6.0 35.0 30.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3254","port":32540}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

This is a planning aid, not a substitute for bench experience: yields, waste and prices are your inputs, and real material varies. Check critical figures against a test piece before committing expensive stock. Currency is unitless — use your own.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (32xx · Crafts, Tools & Manual Making).
