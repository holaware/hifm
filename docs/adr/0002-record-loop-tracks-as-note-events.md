# Record Loop Tracks as Note Events

Version 1 needs synchronized performance layers on the stock FM-1. HiChord's six long audio tracks use dedicated memory, and equivalent PCM recording exceeds Dinghy's memory budget. HiFM records timed note events and copies the sound settings for each take, which makes synchronized playback and independent muting possible within a smaller storage budget.

Playback uses the synth, so recorded tracks share the voice and processing budgets with live performance. A track preserves the pitches and sound settings originally heard. A chord sequence stores scale-degree selections so the same progression follows the current key. Both repeat in musical time, so a tempo change alters playback speed while preserving loop pitches. Rendered audio, including vocals and the exact output of effects, is outside this loop format. The supported track count depends on hardware measurements.

Playback and recording use a shared arrangement transport. Each live or arranged part owns its notes, so releasing a live chord or muting a track leaves coincident notes from other parts sounding. A Version 1 take captures live chord, arpeggio, and drum events. Sequences and built-in drum patterns can accompany a take and have their own playback state.

[Memory comparison](../HICHORD-COMPATIBILITY.md#looper-and-the-main-design-tradeoff)
