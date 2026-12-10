# HiFM Roadmap

HiFM brings HiChord-style chord playing and arrangement to the stock M-VAVE FM-1. Each release adds a playable on-device feature and builds on the previous milestone. **v1.0** targets parity with the selected HiChord Rev 3.0 workflows that the FM-1 can support on its own. The [compatibility report](HICHORD-COMPATIBILITY.md) describes the reference features and hardware limits.

## Chord Performance

| Release | New On-Device Feature | Release Behavior |
| --- | --- | --- |
| **v0.1** | Chord Play | Play the seven diatonic chords in C major with one onboard sound and see the active chord on screen. Use seven adjacent white keys as chord triggers. The most recently pressed trigger still held selects the chord. |
| **v0.2** | Key and octave | Select any of the 12 major keys with SELECT and shift the register with OCT− and OCT+. Changes apply to the next chord selection. Start in C major at the default octave on a fresh install. Restore the last key and octave on later boots. |
| **v0.3** | Chord variations | Use eight separate momentary controls for the HiChord Default variations. The newest held variation wins. Releasing it restores the previous held variation or the base chord. Shared pitches keep sounding during chord changes. |
| **v0.4** | Arpeggiator | Play the notes of a held chord in a selectable pattern and rate tied to the instrument's tempo. |

The v0.3 variations are Aug (Dreamy), Major/Minor (Flip), Dom7 (Bluesy), Dim/Min (Dark), Maj7/min7 (Jazzy), 6th/Sus2 (Sweet), Sus4 (Open), and 9th (Lush). A full ninth voicing needs five distinct pitches. Verify the physical key positions and any chord combinations the manual leaves ambiguous on the FM-1. [HiChord Default mode](https://updater.hichord.shop/manual/#joystick) · [Play Mode decision](adr/0001-play-mode-chord-transitions.md)

## Live Arrangement

| Release | New On-Device Feature | Release Behavior |
| --- | --- | --- |
| **v0.5** | Drum kit | Play individual percussion hits from the panel. |
| **v0.6** | Drum accompaniment | Start a built-in drum pattern and play over it. The arrangement transport controls accompaniment while live playing remains available. |
| **v0.7** | Chord sequencer | Enter scale-degree choices step by step and play them back at the shared tempo. The progression follows the current key. |
| **v0.8** | Single-track looper | Choose a bar count, record a take after a count-in, and play over the repeating take. Record live chord, arpeggio, and drum events with their performed timing and pitches. |
| **v0.9** | Layered looping | Record at least one additional take using a different onboard sound. Start the new take at the first loop's boundary. Each take retains its pitches and sound settings, follows tempo changes, and can be muted or cleared independently. |
| **v0.10** | Track mixer | Adjust each track's level, mute tracks, or solo one while continuing to play live. |
| **v0.11** | Bounce | Add a playing chord sequence or drum pattern to a loop track as note events. |

The sequencer, drum patterns, and loops share a tempo and transport. Live and arranged parts own their notes independently. Loop tracks capture note events and sound settings, so playback synthesizes the take again. Measure hardware limits before setting a track count beyond two. [Loop recording decision](adr/0002-record-loop-tracks-as-note-events.md)

## Harmony, Performance Modes, and Sound

| Release | New On-Device Feature | Release Behavior |
| --- | --- | --- |
| **v0.12** | Expanded harmony | Play more scales and use the Extended, Chromatic, Borrow, and OG variation sets. |
| **v0.13** | Voicing controls | Choose inversions, bass notes, and voice leading. Adjust or lock individual degrees, and play slash chords. |
| **v0.14** | Strum | Roll the notes of a chord at a selectable speed. |
| **v0.15** | Lead | Play single notes from the degree keys and shift their pitch with momentary controls. |
| **v0.16** | Drone | Sustain chords hands-free and transition between them. |
| **v0.17** | Rhythmic repeat | Retrigger held chords or drum hits at a selected rate. |
| **v0.18** | Onboard sound library | Choose and shape a range of built-in sounds from the FM-1 panel. |
| **v0.19** | Effects | Shape sounds with onboard filters, modulation, delay, reverb, and other effects that fit the measured audio budget. |
| **v0.20** | Presets | Save and recall a performance setup on the device. |
| **v1.0** | Arrangement recall | Save and reopen an arrangement on the FM-1. Verify the selected standalone workflows on hardware and document any remaining parity gaps. |

## Release Support

Give the v0.1 package and settings their own HiFM identity. Verify installation, USB rescue, and updates on a stock FM-1. The inherited Dinghy release parser limits the minor field to a single digit. Adapt it for tags such as `v0.10` before that milestone. The SMK-37 build remains available as an inherited target. Dinghy's USB MIDI remains available as optional connectivity. [Packaging guide](MAKE-IT-YOURS.md)

## Post-v1.0 Candidates

These versions are a proposed order. The standalone v1.0 scope excludes training and workflows that require a companion app, website, or host tool.

| Candidate | Feature |
| --- | --- |
| **v1.1** | **Ear training.** Practice intervals, chords, and progressions on the FM-1. |
| **v1.2** | **Rhythm training.** Practice timed chord changes with original exercises and scoring. |
| **v1.3** | **Sample import.** Transfer pitched samples and user drum kits from a host tool. |
| **v1.4** | **Companion editor.** Edit sounds and patterns and back up or restore device data. |
| **Unassigned** | Expanded DAW routing, community sharing, audio-loop recording, and internal-source vocoding. Each needs a separate scope or feasibility decision. |

## Outside Stock FM-1 Scope

Native microphone sampling, acoustic tuning, live microphone vocoding, and physical TRS MIDI output require hardware paths unavailable on the stock FM-1.
