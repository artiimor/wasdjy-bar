import QtQuick
import QtQuick.Shapes
import qs.config
import qs.services

Shape {
  id: root
  required property Item target
  property color fillColor: Theme.ui.bg ?? "transparent"
  property color strokeColor: Theme.ui.accent ?? "transparent"
  property real flare: Panel.globalRadius

  readonly property real w: target.width
  readonly property real h: target.height + 1
  readonly property real r: Math.min(Panel.globalRadius, h / 2, w / 2)
  readonly property real f: Math.min(flare, h / 2)

  x: target.x - f
  y: target.y - 1
  width: w + 2 * f
  height: h
  preferredRendererType: Shape.CurveRenderer

  ShapePath {
    fillColor: root.fillColor
    strokeColor: root.strokeColor
    strokeWidth: 1

    // coordinates relative to the pill's top-left, shifted by the flare
    startX: 0; startY: 0
    PathLine { x: root.w + 2 * root.f; y: 0 }
    PathArc {
      x: root.w + root.f; y: root.f
      radiusX: root.f; radiusY: root.f
      direction: PathArc.Counterclockwise
    }
    PathLine { x: root.w + root.f; y: root.h - root.r }
    PathArc {
      x: root.w + root.f - root.r; y: root.h
      radiusX: root.r; radiusY: root.r
      direction: PathArc.Clockwise
    }
    PathLine { x: root.f + root.r; y: root.h }
    PathArc {
      x: root.f; y: root.h - root.r
      radiusX: root.r; radiusY: root.r
      direction: PathArc.Clockwise
    }
    PathLine { x: root.f; y: root.f }
    PathArc {
      x: 0; y: 0
      radiusX: root.f; radiusY: root.f
      direction: PathArc.Counterclockwise
    }
  }
}
