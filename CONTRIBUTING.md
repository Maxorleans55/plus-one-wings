# Contributing to +1 Wings

## Workflow

1. **Pick an issue** from the current milestone and assign yourself. Unplanned work gets an issue first.
2. **Branch** from `main`: `feature/<issue>-<slug>`, `fix/<issue>-<slug>` or `chore/<issue>-<slug>`
   (for example `feature/12-legon-landmarks`).
3. **Commit** in small steps using [Conventional Commits](https://www.conventionalcommits.org):
   `feat(map): add Balme Library to the Legon world`, `fix(ui): ...`, `test(mock): ...`, `docs: ...`, `chore(ci): ...`.
4. **Open a pull request** with the template filled in, `Closes #<issue>`, labels and the milestone.
5. **Review:** at least one approval from a code owner and a green CI run before merging. Squash-merge.

## Running it locally

```
luacheck src                                         # lint
lua5.1 tools/mock/run.lua src                        # mock-engine play-through
python3 tools/build-place.py src PlusOneWings.rbxlx  # rebuild the place, then open it in Roblox Studio
```

Or sync live into Studio with [Rojo](https://rojo.space) and `default.project.json`.

## Ground rules

- The server is authoritative. Clients send requests through the `Action` remote; the server validates and rate-limits them.
- Never invent Roblox asset, animation, game pass or product ids. Use real ids or leave the feature disabled (`id = 0`).
- Balance numbers live in `src/ReplicatedStorage/Wings/Config.lua`, not in the services.
- New behaviour gets a check in `tools/mock/run.lua`.

## Labels

| Group | Labels | Meaning |
|---|---|---|
| type | `epic`, `feature`, `bug`, `chore`, `docs`, `test` | What kind of work it is (exactly one) |
| area | `world-map`, `server`, `client-ui`, `gameplay`, `audio-art`, `ci-tooling` | Which part of the code it touches |
| priority | `P0` to `P3` | P0 blocks a release; P3 is nice to have |
| size | `S`, `M`, `L` | Half a day, one or two days, three days or more (split it) |
| status | `blocked`, `needs-review` | Workflow state |

Labels, milestones and the planned issues are kept as code in `planning/` and applied with
`tools/github/bootstrap.ps1`, so the setup can be reviewed and reproduced.
