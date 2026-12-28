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
  readonly property real flareSize: 8

  // CurveRenderer does not repaint on a colour change alone (theme loading or
  // switching), so move the path start by an invisible amount to force it
  property real repaintNudge: 0
  onFillColorChanged: repaintNudge = repaintNudge ? 0 : 0.01
  onStrokeColorChanged: repaintNudge = repaintNudge ? 0 : 0.01

  // The half pixel puts the 1px straight strokes on a pixel centre, or they smear over two
  x: Math.round(target.x) - flareSize + 0.5
  y: Math.round(target.y) - 0.5
  preferredRendererType: Shape.CurveRenderer // Do not have weird pixels

  transform: Scale {
    origin.x: root.pillWidth / 2 + root.flareSize
    xScale: root.mirrored ? -1 : 1
  }

  ShapePath {
    fillColor: root.fillColor
    strokeColor: root.strokeColor
    strokeWidth: 1

    // Draw top line from left to right
    startX: 0; startY: root.repaintNudge
    // Top horizontal line
    PathLine { x: root.pillWidth + 2 * root.flareSize; y: 0 }

    // Draw right vertical line corner
    PathLine { x: root.pillWidth + root.flareSize; y: root.flareSize }

    // Draw vertical line
    PathLine { x: root.pillWidth + root.flareSize; y: root.shapeHeight - root.flareSize }

    // Draw diagonal line
    PathLine { x: root.pillWidth; y: root.shapeHeight }

    // Draw bottom line
    PathLine { x: 0; y: root.shapeHeight }
  }
}
