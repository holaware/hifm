# Use Last-Held Priority and Preserve Shared Pitches in Play Mode

Play Mode serves live progressions on both the onboard synth and USB MIDI. The most recently pressed trigger still held selects the active chord, so overlapping presses let a player move between chords without a gap or an extra chord sounding. Both outputs preserve pitches shared by successive voicings, so a momentary variation changes only the affected notes.

A key or octave change applies on the next chord selection. The active chord keeps the key and octave from its selection, including when a variation is applied or released. Returning to an earlier held trigger selects it afresh using the current key and octave. This lets the player prepare the next chord while sustaining the current one.

The beta uses the eight documented Rev 3.0 Default variations. The most recently pressed variation that is still held applies to the active chord. Releasing it restores the previous held variation, or the base chord when none is held. [HiChord Default mode](https://updater.hichord.shop/manual/#joystick)
