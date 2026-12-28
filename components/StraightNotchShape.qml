import QtQuick
import QtQuick.Shapes
import qs.config
import qs.services

Shape {
  id: root
  required property Item target
  property bool mirrored: false
  property color fillColor: Theme.ui.bg ?? "transparent"
  property color strokeColor: Theme.ui.accent ?? "transparent"

  readonly property real pillWidth: Math.round(target.width)
  readonly property real pillHeight: Math.round(target.height)
  readonly property real shapeHeight: Math.round(target.height)
  readonly property real flareSize: 8

  property real repaintNudge: 0
  onFillColorChanged: repaintNudge = repaintNudge ? 0 : 0.01
  onStrokeColorChanged: repaintNudge = repaintNudge ? 0 : 0.01

  // The half pixel puts the 1px straight strokes on a pixel centre, or they smear over two
  x: Math.round(target.x) - flareSize + 0.5
  y: Math.round(target.y) - 0.5
  preferredRendererType: Shape.CurveRenderer // Do not have weird pixels

  transform: Scale {
    origin.y: root.pillHeight / 2 + 0.5 // 0.5 to adjust the half pixel round
    yScale: root.mirrored ? -1 : 1
  }

  ShapePath {
    fillColor: root.fillColor
    strokeColor: root.strokeColor
    strokeWidth: 1

    // will paint from there Clockwise
    // Draw top line from left to right
    startX: 0; startY: root.repaintNudge
    // Top horizontal line
    PathLine { x: root.pillWidth + 2 * root.flareSize; y: 0 }

    // Draw first top right vertical line corner
    PathLine { x: root.pillWidth + 2 * root.flareSize - root.flareSize; y: root.flareSize }

    // Draw right vertical line
    PathLine { x: root.pillWidth + root.flareSize; y: root.shapeHeight - root.flareSize }
    
    // Draw right diagonal line
    PathLine { x: root.pillWidth; y: root.shapeHeight }

    // Draw bottom line
    PathLine { x: root.flareSize + root.flareSize; y: root.shapeHeight }

    // Draw right diagonal line
    PathLine { x: root.flareSize; y: root.shapeHeight - root.flareSize }

    // Draw left vertical line
    PathLine { x: root.flareSize; y: root.flareSize }

    // Draw first top right vertical line corner
    PathLine { x: 0; y: 0 }
  }
}
