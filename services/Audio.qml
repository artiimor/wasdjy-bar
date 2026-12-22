pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Services.Pipewire

Singleton {
  property real volume: Pipewire.defaultAudioSink?.audio?.volume ?? 0
  property bool showAllDevices: false
  property string defaultName: Pipewire.defaultAudioSink?.description || Pipewire.defaultAudioSink?.nickname || Pipewire.defaultAudioSink?.name || ""
  property var sinkNodes: Pipewire.nodes.values.filter(n => n.isSink && !n.isStream)

  PwObjectTracker {
    objects: [ Pipewire.defaultAudioSink ]
  }

  PwObjectTracker {
    objects: Audio.sinkNodes
  }

  function setVolume(v) {
    const audio = Pipewire.defaultAudioSink?.audio
    audio.volume = v;
  }

  function getIcon() {
    if (Audio.volume == 0) return "\u{f0581}"
    if (Audio.volume <= 0.33) return "\u{f057f}"
    if (Audio.volume > 0.33 && Audio.volume <= 0.66) return "\u{f0580}"
    return "\u{f057e}"
  }

  function setVolumeInNode(node, volume) {
    node.audio.volume = volume
  }

  function getVolumeInNode(node) {
    return node.audio?.volume
  }

  function setNodeAsDefaultAudioSink(node) {
    Pipewire.preferredDefaultAudioSink = node
  }
}
