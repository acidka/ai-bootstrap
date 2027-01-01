# Archive

Finished items moved out of living logs so they stay short. **Nothing is ever deleted**: an item leaves a log only by
moving here, word for word.

## Rule

| Log | Limit (`wc -l`) |
|---|---|
| [Roadmap](../04-roadmap.md) | **400 lines** |
| [Decision log](../README.md#decision-log) (`docs/README.md`) and other logs | **300 lines** |

Reference docs, plans, research, and archive files themselves have no line limit.

- **Trigger:** the change that pushes a log over its limit also moves the oldest finished items (✅ done, ❌ dropped,
  oldest decision rows) **word for word** into `docs/archive/<name>-<YYYY-MM>.md` under the same headings until the log
  is back under the limit.
- Leave a single pointer line in the original section, e.g.:
  `- 12 earlier done items → [archive/roadmap-done-YYYY-MM.md](archive/roadmap-done-YYYY-MM.md#phase-0-foundation)`.
- Keep open, in-progress, blocked, on-hold items, and the newest few done items in the living log.
- Fix relative links (`../`) when moving if needed, without rewording the archived text.

## Files

| File | From | Moved |
|---|---|---|
| *(none yet)* | | |
