# HiFM

HiFM is a Dinghy-based chord instrument for the stock M-VAVE FM-1. The current application is still the Dinghy demo in `firmware/src/dinghy.c`.

## Project Decisions

- **Scope.** Read [the roadmap](docs/ROADMAP.md) before changing release behavior. The FM-1 defines the panel layout and release checks. Keep inherited SMK-37 builds available.
- **Terminology.** Read [the glossary](GLOSSARY.md) when naming musical concepts such as chord triggers, voicings, sequences, and loop tracks. Use the same terms in code and docs.
- **Play behavior.** Read [the chord transition decision](docs/adr/0001-play-mode-chord-transitions.md) when changing triggers, variations, key or octave handling, note allocation, or MIDI output.
- **Arrangement.** Read [the loop recording decision](docs/adr/0002-record-loop-tracks-as-note-events.md) when changing sequencing, recording, transport, or note ownership.
- **HiChord behavior.** Use [the compatibility report](docs/HICHORD-COMPATIBILITY.md) to find the official reference and distinguish existing Dinghy support from new work.

## Firmware Workflow

- **Platform.** Read [the Dinghy API](docs/API.md) before touching panel input, MIDI, display, storage, or audio. Reuse the inherited platform and clock/MIDI helpers where they fit. Keep `platform_poll()` running in the main loop.
- **Timing.** Follow [the chip rules](docs/RULES.md) for fixed-point audio, interrupt budgets, HAL register access, and flash writes. Check worst-case render time on an FM-1 when changing the audio workload.
- **Unit tests.** Follow [Adding a C Unit Test](README.md#adding-a-c-unit-test) when adding function-level C coverage. Run the selected test to verify the expected failure and the fix, then run the full unit suite.
- **Verification.** Exercise application behavior with `sh tests/run_host.sh [script]` on Linux. Use `tests/scripts/` and `tests/host.c` for panel and MIDI scenarios. The native macOS runner currently fails on the inherited `.pool` section declaration. Build the FM-1 package before running `sh tests/run_tests.sh`. Build SMK-37 packages first when checking all targets, since they share build intermediates.
- **Release.** Read [the package identity guide](docs/MAKE-IT-YOURS.md) before changing packaging, storage identity, or release automation. Version tags trigger [the inherited release workflow](.github/workflows/release.yml). HiFM's package identity and dotted beta suffix support are first-beta work.

## Agent skills

- **Issue tracker.** Use GitHub Issues for `holaware/hifm`. See [issue tracker](docs/agents/issue-tracker.md).
- **Triage labels.** Use the [triage label mapping](docs/agents/triage-labels.md).
- **Domain docs.** HiFM uses a single domain context. See [domain docs](docs/agents/domain.md).
