pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire

Singleton {
  property real volume: Pipewire.defaultAudioSink?.audio?.volume ?? 0

  PwObjectTracker {
    objects: [ Pipewire.defaultAudioSink ]
  }

  function setVolume(v) {
    const audio = Pipewire.defaultAudioSink?.audio
    audio.volume = v;
  }
}
