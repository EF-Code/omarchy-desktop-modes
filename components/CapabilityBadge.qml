import QtQuick
import qs.Commons as Commons

Rectangle {
  id: root

  property string status: "supported"
  property string label: ""
  property color foreground: Commons.Color.foreground

  implicitWidth: badgeText.implicitWidth + Commons.Style.space(16)
  implicitHeight: Math.max(Commons.Style.space(28), badgeText.implicitHeight + Commons.Style.space(8))
  radius: Commons.Style.cornerRadius
  color: root.status === "supported" || root.status === "ready"
    ? Qt.alpha(Commons.Color.accent, 0.18)
    : Qt.alpha(Commons.Color.urgent, 0.16)
  border.width: 1
  border.color: root.status === "supported" || root.status === "ready" ? Commons.Color.accent : Commons.Color.urgent

  Text {
    textFormat: Text.PlainText
    id: badgeText
    anchors.centerIn: parent
    text: root.label || (root.status === "supported" ? "Supported" : root.status)
    color: root.foreground
    font.family: Commons.Style.font.family
    font.pixelSize: Commons.Style.font.caption
  }
}
