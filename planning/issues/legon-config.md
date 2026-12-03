## Summary

Register World 9 "Legon" in the game configuration so every system (unlocking, teleporting, lighting, music, pads, races, saving) picks it up.

## Tasks

- [ ] Add `{ id = 9, key = "legon", name = "University of Ghana", ... }` to `C.Worlds` in `src/ReplicatedStorage/Wings/Config.lua`, following the spacing of worlds 1 to 8 (origin `Vector3.new(24000, 440, 0)`)
- [ ] Set `cost`, `pad`, `ground`, `rock`, `accent`, `sky`, `fog` and `music` from the approved spec
- [ ] Add the music key and its library asset id to `C.Music` (no invented ids: only tracks found in the Roblox audio library)
- [ ] Check `Data.validate` accepts world 9 in old and new saves
- [ ] Check the Worlds panel shows the tenth card correctly

## Acceptance criteria

- A save that owns world 8 can unlock world 9 with enough coins, and a save without world 8 cannot
- Teleporting to world 9 applies its lighting and music
- The mock play-through still passes

## Depends on

The design spec issue.
