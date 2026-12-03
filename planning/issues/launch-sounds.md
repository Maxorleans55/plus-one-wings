## Summary

The game is silent apart from music until the 23 sound effects in `assets/sfx` are uploaded to Roblox and their ids are in `src/ReplicatedStorage/Wings/SoundIds.lua`.

## Tasks

- [ ] Upload the `.ogg` files (Studio Asset Manager > Bulk Import, or `assets/sfx/upload_sounds.py` with an Open Cloud API key)
- [ ] Respect the upload limit: 100 a month with an ID-verified account, 10 in total otherwise; follow the priority order in `assets/sfx/README.md`
- [ ] Commit the generated `SoundIds.lua`
- [ ] Rebuild `PlusOneWings.rbxlx`

## Acceptance criteria

- Training, flapping, coins, unlocks, hatching, races and UI clicks play their sounds in Studio
- The Settings toggle mutes and unmutes sound effects
