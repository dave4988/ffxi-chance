# chance

An [Ashita v4](https://www.ashitaxi.com/) addon for Final Fantasy XI that executes any command with a given percent chance.

Ever wanted a macro to *occasionally* say something in party chat without spamming it every single time? Now you can Papa Roach Last Resort your heart out without risking the entire party /blist adding you.

## Installation

1. Download or clone this repository.
2. Copy the `chance` folder into your `Ashita/addons/` directory, so the file sits at:
   ```
   Ashita/addons/chance/chance.lua
   ```
3. Load it in-game:
   ```
   /addon load chance
   ```
4. (Optional) Add `/addon load chance` to your `scripts/default.txt` so it loads automatically on launch.

## Usage

```
/chance <percent> <command>
```

- `<percent>` — the chance the command fires, from just above `0` up to `100`. Decimals are allowed (e.g. `2.5`).
- `<command>` — any full client command, **including the leading slash**. Everything after the percent is passed through verbatim, so quotes and targeting tokens like `<t>` and `<me>` work normally.

If the roll fails, nothing happens — no chat output, no error. That's the point.

## Examples

A Last Resort macro that only occasionally comments:

```
/ja "Last Resort" <me>
/chance 5 /p Cut my life into pieces, this is my {Last Resort}!
```

## Notes

- Works with any command, not just chat — party, linkshell, say, yell, shout, emotes, or anything else the client accepts.
- FFXI macro lines are limited to roughly 60 characters, so keep your chance lines reasonably short.
- Invalid usage (missing arguments, percent out of range, or a command without a leading slash) prints a usage message to your chat log instead of failing silently.

## License

Do whatever you want with it. I don't care.