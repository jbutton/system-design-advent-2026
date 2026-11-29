# system-design-advent-2026

Small, working Ruby implementations of the systems from Devmaxx's Advent of System Design (December 2026).
This repo is a public portfolio piece. Code quality, tests and PR history are the point.

## Hard rules

- Never reproduce the advent's questions or answers in code, docs, commits or PRs. Describe problems in Robert's own words.
- Do not help answer the advent's daily questions. Robert answers them himself on the site first.
  After he says he has submitted, explaining the concepts in depth is fine.
- Never commit secrets or `.env` files.

## Workflow

1. `bundle exec rake 'new[NN,slug]'` scaffolds `days/NN_slug/`.
2. Branch `day-NN-slug`. Write specs first, then the code.
3. `bundle exec rake` must pass (RuboCop + RSpec) before opening a PR.
4. Fill in the PR template, including the "Claude" section.
5. Run `/code-review` on the PR, fix what is real, then squash-merge.

## Conventions

- Ruby 4.0, stdlib first. No Rails. Add a gem only when it carries real weight, and say why in the PR.
- `# frozen_string_literal: true` everywhere. Small objects with one job each.
- Inject time, randomness and storage (a `clock:`, `rng:`, `store:` keyword) so specs are fast and deterministic. No `sleep` in specs.
- Specs describe behaviour, not implementation. Cover edge cases and concurrency where the design depends on it.
- Each day's README explains the design, trade-offs, and what breaks at 10x load.

## Commands

- `bundle exec rake` runs lint and all specs.
- `bundle exec rspec days/NN_slug` runs one day.
- `bundle exec rubocop -a` autocorrects safe offenses.
