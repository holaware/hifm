# HiFM

HiFM is a custom firmware project for the M-VAVE FM-1. The goal is to make the FM-1 a standalone chord instrument. Play a progression with seven scale-degree keys, change the chord quality with a momentary variation, and build an arrangement with drums, a sequencer, and synchronized loops.

HiFM builds on Dinghy for the FM-1's panel, display, audio, MIDI, storage, and update system. HiChord Rev 3.0 is the reference for the musical workflows. HiFM maps those workflows to the FM-1's keys, buttons, and knobs. [Dinghy](https://github.com/zvenson/dinghy) · [HiChord manual](https://updater.hichord.shop/manual/)

## Status and Roadmap

The current checkout runs Dinghy's four-voice sine demo. HiFM's chord and arrangement features are planned.

| Release | Target |
| --- | --- |
| **v0.1** | Play seven diatonic chords in C major with one onboard sound and see the active chord on the display. |
| **v0.x** | Add one playable feature per release, from key changes and eight chord variations through arpeggiation, drums, sequencing, layered note-event loops, and sound design. |
| **v1.0** | Save and reopen arrangements on the FM-1 and verify feature parity for the selected standalone HiChord workflows. |

Ear training, rhythm training, sample import, and companion editing are post-v1.0 candidates. The v1.0 workflows run directly on the FM-1.

The stock M-VAVE FM-1 is the supported release target. The SMK-37 build is inherited from Dinghy. See the [roadmap](docs/ROADMAP.md) for release requirements and later features, the [glossary](GLOSSARY.md) for musical terminology, and the [compatibility report](docs/HICHORD-COMPATIBILITY.md) for the FM-1 comparison.

## Develop

The current application entry point is [firmware/src/dinghy.c](firmware/src/dinghy.c). Use the [Dinghy API](docs/API.md) for platform interfaces and the [chip rules](docs/RULES.md) for the audio and memory limits.

### C Unit Tests

From the repository root, use Make and Docker to run all C unit tests or select one by its filename stem. The container provides the compiler and runs directly from the source checkout without a firmware build.

```sh
make unit-test
make unit-test TEST=smk_wheel_test
```

With GCC or Clang installed, you can run the same tests directly.

```sh
sh tests/run_unit_tests.sh
sh tests/run_unit_tests.sh smk_wheel_test
```

#### Adding a C Unit Test

1. Create `tests/unit/<name>_test.c` or add a case to the existing test for that helper. Write a `main()` that calls the production function with explicit inputs, checks the expected result, and returns nonzero on failure. The pitch-wheel test shows how to feed known inputs into a real helper and report a failing check. [Pitch-wheel example](tests/unit/smk_wheel_test.c)
2. For a new file, add its stem without `.c` to the `tests` list in [the unit test runner](tests/run_unit_tests.sh). If the test needs additional compiler flags, add a branch for that test in `run_test()`.
3. Run `make unit-test TEST=<name>_test` or `sh tests/run_unit_tests.sh <name>_test`, substituting the actual stem. Confirm the new check fails for the expected reason, implement the smallest change that fixes it, then rerun the same test. Run the full unit suite once it passes.

### Host Simulation

To run the inherited demo on a Linux host with a C compiler, Python 3, and Pillow:

```sh
sh tests/run_host.sh
```

The host runner writes WAV and PNG files under `build/host/`. The inherited `.pool` section declaration currently prevents a native macOS host build.

### Build Firmware

From the repository root, run the following with Make and Docker running with support for `linux/amd64` containers.

```sh
make build
```

Docker provisions Python, Pillow, the JieLi toolchain, and the AC79 SDK. The build writes `build/hifm.fwsc` to your checkout.

To run the build directly on x86-64 Linux, install Python 3 with Pillow, the JieLi toolchain, and the AC79 SDK.

```sh
python3 -m pip install Pillow
sh tools/get_toolchain.sh
sh tools/get_ac79_sdk.sh
sh build.sh
```

See the [build dependency guide](docs/BUILD-DEPENDENCIES.md) for the pinned versions, offline provisioning, and checksum verification.

This produces the same `build/hifm.fwsc` under the inherited Dinghy identity. See the [package identity and release guide](docs/MAKE-IT-YOURS.md) for the remaining fork setup.

## License

GPL-3.0-only. See the [license](LICENSE) and [upstream credits and third-party notices](LICENSING.md).
