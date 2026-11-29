# System Design Advent 2026

[![CI](https://github.com/jbutton/system-design-advent-2026/actions/workflows/ci.yml/badge.svg)](https://github.com/jbutton/system-design-advent-2026/actions/workflows/ci.yml)

In December 2026 I'm doing [Devmaxx's Advent of System Design](https://www.devmaxx.dev/advent), a daily system design puzzle.
I answer each day's questions myself on the site. Then, for the topics worth building, I build a small working version in Ruby here, with tests, a design note and a reviewed PR.

This repo contains no questions or answers from the advent, only my own implementations and notes.

## Progress

| Day | System | Notes | PR |
|---|---|---|---|
| | | | |

## How each day is built

- `days/NN_slug/lib`: the implementation, stdlib Ruby where possible.
- `days/NN_slug/spec`: RSpec, written before the code. Time, randomness and storage are injected so specs are fast and deterministic.
- `days/NN_slug/README.md`: the design, trade-offs and what breaks at 10x load.
- One branch and one squash-merged PR per day. CI runs RuboCop and RSpec on every PR.

## How I work with Claude

I use [Claude Code](https://claude.com/claude-code) as a pair programmer, not as an answer key.

- I answer the advent's questions on my own. The advent asks for this, and it's how I learn.
- When I build a system, Claude helps with scaffolding, test ideas, edge cases and refactoring.
- Every PR gets a Claude code review before merge. The PR description says what it found and what I changed.
- [`CLAUDE.md`](CLAUDE.md) holds the rules Claude follows in this repo.

## Run it

```sh
bundle install
bundle exec rake                      # lint + all specs
bundle exec rake 'new[2,rate_limiter]' # scaffold a new day
```

Requires Ruby 4.0 (see `.ruby-version`; `mise install` picks it up).

## License

[MIT](LICENSE)
