import QtQuick
import QtQuick.Shapes
import qs.config
import qs.services

Shape {
  id: root
  required property Item target
  property bool mirrored: false // true for a pill stuck to the right edge
  property color fillColor: Theme.ui.bg ?? "transparent"
  property color strokeColor: Theme.ui.accent ?? "transparent"

  readonly property real pillWidth: Math.round(target.width)
  readonly property real shapeHeight: Math.round(target.height)
  readonly property real flareRadius: Math.min(Panel.notchFlareRadius, shapeHeight / 2)
  readonly property real cornerRadius: Math.min(Panel.notchCornerRadius, shapeHeight - flareRadius)
  readonly property real cornerHandle: cornerRadius * (1 - Panel.notchSmoothing)

  // CurveRenderer does not repaint on a colour change alone (theme loading or
  // switching), so move the path start by an invisible amount to force it
  property real repaintNudge: 0
  onFillColorChanged: repaintNudge = repaintNudge ? 0 : 0.01
  onStrokeColorChanged: repaintNudge = repaintNudge ? 0 : 0.01

  // The half pixel puts the 1px straight strokes on a pixel centre, or they smear over two
  x: Math.round(target.x) - flareRadius + 0.5
  y: Math.round(target.y) - 0.5
  preferredRendererType: Shape.CurveRenderer // Do not have weird pixels

  transform: Scale {
    origin.x: root.pillWidth / 2 + root.flareRadius
    xScale: root.mirrored ? -1 : 1
  }

  ShapePath {
    fillColor: root.fillColor
    strokeColor: root.strokeColor
    strokeWidth: 1

    // coordinates relative to the pill's top-left, shifted by the flare
    // will paint from there Clockwise
    // Draw top line from left to right
    startX: 0; startY: root.repaintNudge
    // Top horizontal line
    PathLine { x: root.pillWidth + 2 * root.flareRadius; y: 0 }

    // Draw first top right circle
    PathArc {
      x: root.pillWidth + root.flareRadius
      y: root.flareRadius
      radiusX: root.flareRadius
      radiusY: root.flareRadius
      direction: PathArc.Counterclockwise
    }

    // Draw right vertical line
    PathLine { x: root.pillWidth + root.flareRadius; y: root.shapeHeight - root.cornerRadius }

    // draw bottom right corner
    PathCubic {
      x: root.pillWidth + root.flareRadius - root.cornerRadius
      y: root.shapeHeight
      control1X: root.pillWidth + root.flareRadius
      control1Y: root.shapeHeight - root.cornerHandle
      control2X: root.pillWidth + root.flareRadius - root.cornerHandle
      control2Y: root.shapeHeight
    }

    // Draw bottom line
    PathLine { x: 0; y: root.shapeHeight }

    // Draw bottom left circle
    // PathArc {
    //   x: root.flareRadius
    //   y: root.shapeHeight - root.cornerRadius
    //   radiusX: root.cornerRadius
    //   radiusY: root.cornerRadius
    //   direction: PathArc.Clockwise
    // }

    // Draw left vertical line
    // PathLine { x: root.flareRadius; y: root.flareRadius }

    // Draw top left circle
    // PathArc {
    //   x: 0
    //   y: 0
    //   radiusX: root.flareRadius
    //   radiusY: root.flareRadius
    //   direction: PathArc.Counterclockwise
    // }
  }
}
