import QtQuick
import qs.Commons as Commons

Rectangle {
  id: root

  property string message: ""
  property bool warning: false
  property color foreground: Commons.Color.foreground

  visible: message !== ""
  implicitHeight: visible ? bannerText.implicitHeight + Commons.Style.space(18) : 0
  radius: Commons.Style.cornerRadius
  color: warning ? Qt.alpha(Commons.Color.urgent, 0.16) : Qt.alpha(Commons.Color.accent, 0.14)
  border.width: 1
  border.color: warning ? Commons.Color.urgent : Commons.Color.accent

  Text {
    textFormat: Text.PlainText
    id: bannerText
    anchors.fill: parent
    anchors.margins: Commons.Style.space(9)
    text: root.message
    color: root.foreground
    font.family: Commons.Style.font.family
    font.pixelSize: Commons.Style.font.caption
    wrapMode: Text.WordWrap
    verticalAlignment: Text.AlignVCenter
  }
}
