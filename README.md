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

To run the inherited demo on a Linux host with a C compiler, Python 3, and Pillow:

```sh
sh tests/run_host.sh
```

The host runner writes WAV and PNG files under `build/host/`. The inherited `.pool` section declaration currently prevents a native macOS host build.

From the repository root, run the following with Make and Docker running with support for `linux/amd64` containers.

```sh
make build
```

Docker provisions Python, Pillow, the JieLi toolchain, and the AC79 SDK. The build writes `build/hifm.fwsc` to your checkout.

To run the build directly on x86-64 Linux, install Python 3 with Pillow, the JieLi toolchain, and the AC79 SDK.

```sh
python3 -m pip install Pillow
sh tools/get_toolchain.sh
git clone --depth 1 --branch AC79NN_SDK_V1.2.1_2023-12-13 \
  https://gitee.com/Jieli-Tech/fw-AC79_AIoT_SDK.git ~/fw-AC79_AIoT_SDK
sh build.sh
```

This produces the same `build/hifm.fwsc` under the inherited Dinghy identity. See the [package identity and release guide](docs/MAKE-IT-YOURS.md) for the remaining fork setup.

## License

GPL-3.0-only. See the [license](LICENSE) and [upstream credits and third-party notices](LICENSING.md).
