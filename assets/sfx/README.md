# +1 Wings sound effects

23 original sound effects for the +1 Wings Roblox game, generated in code:

- `make_sfx.py` + `render-sfxr.js`: the generator. Retro blips, coins, cracks and beeps come from
  [jsfxr](https://github.com/chr15m/jsfxr) (UNLICENSE); bells, wind, flaps, whooshes and chords are numpy synthesis.
  Rebuild with `npm i jsfxr && python3 make_sfx.py`.
- Every sound comes as `.wav`, `.ogg` and `.mp3`. `sounds.json` lists names, lengths and descriptions.
- The sounds are yours: no licence or attribution needed.

## Get them into Roblox

Roblox only plays audio uploaded to it. Uploads per month: 100 if your account is ID-verified, 10 in total otherwise,
so upload in this order (most important first):

power_gain, ui_click, wing_flap, wind_loop, wing_evolve, coin, ring, egg_hatch, rebirth, victory,
then purchase, deny, feather, notify, daily_claim, countdown, race_go, whoosh, train_hit, land, level_up, unlock, ui_hover.

**Option A, Roblox Studio:** View > Asset Manager > Bulk Import, pick the `.ogg` files, then right-click each > Copy Asset ID.

**Option B, script:** create an API key at https://create.roblox.com/dashboard/credentials with the Assets API
(Read and Write), then:

    ROBLOX_API_KEY=your-key python3 upload_sounds.py --user-id 12106122672 --max 10

It uploads in the order above, skips sounds already uploaded, and writes `sound_ids.json` plus `SoundIds.lua`,
a ModuleScript the game reads its sound ids from.
