## Summary

Build the campus island and its landmarks in `Map.lua`, using the same procedural part-building approach as the other worlds.

## Tasks

- [ ] Add a `legon` theme branch to `buildWorld` in `src/ServerScriptService/Services/Map.lua`
- [ ] Build each landmark from the spec as a small helper function (for example `balmeLibrary(origin)`), with a `BillboardGui` name label
- [ ] Place the standard pieces: spawn, training pad (`Pad` attribute), egg stand (`Egg`), race gate (`RaceGate`), home portal (`Portal`) and feathers (`FeatherId`, `World`)
- [ ] Mark walkable tops with the `Ground` attribute so landing and raycasts work
- [ ] Reuse the campus layout data from the earlier Christmas at Legon Roblox work where it helps (ug-legon PR #6)

## Acceptance criteria

- The island renders with every landmark from the spec and nothing floats or clips
- Players can land on every rooftop and walk the main paths
- The world stays inside the part budget from the performance issue

## Depends on

The design spec issue and the config issue.
