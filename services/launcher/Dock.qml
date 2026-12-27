pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Hyprland

Singleton {
  // TODO keep only one function
  function getApplicationGroups() {
    let appHash = {};
    let hyprlandTopLevels =Hyprland.focusedWorkspace.toplevels.values

    for(var i = 0; i < hyprlandTopLevels.length ; i++){
      var topLevel = hyprlandTopLevels[i];
      var appId = topLevel.wayland.appId
      if (appHash[appId] === undefined ) {
        appHash[appId] = [topLevel]
      } else {
        appHash[appId].push(topLevel)
      }
    }

    return appHash
  }

  function getGroupsAsHashList() {
    return Object.entries(getApplicationGroups())
      .map(([appId, toplevels]) => ({ appId, toplevels }))
  }

  function getDesktopEntryFromTopLevel(appId) {
    return DesktopEntries.heuristicLookup(appId)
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
