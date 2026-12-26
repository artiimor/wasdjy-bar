pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Hyprland

Singleton {
  // We do not need the workspace in different monitors because we want it to emerge when focused
  // at least for now
  function getTopLevelsInActiveWorkspace() {
    return Hyprland.focusedWorkspace.toplevels.values
  }

  function getDesktopEntryFromTopLevel(topLevel) {
    return DesktopEntries.heuristicLookup(topLevel.wayland.appId)
  }

  // ugly fix to prevent our cursor from moving when we have cursor.no_warps
  // claudio helped me i was a bit lazy
  function focusWithoutWarp(topLevel) {
    Quickshell.execDetached(["hyprctl", "eval", `
      local previous = hl.get_config("cursor:no_warps")
      hl.config({ cursor = { no_warps = true } })
      pcall(function()
        hl.dispatch(hl.dsp.focus({ window = "address:0x${topLevel.address}" }))
        hl.dispatch(hl.dsp.window.bring_to_top())
      end)
      hl.config({ cursor = { no_warps = previous } })
    `])
  }
}
