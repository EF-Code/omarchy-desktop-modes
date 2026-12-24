import QtQuick
import QtQuick.Layouts
import qs.Commons as Commons
import qs.Ui as Ui
import "../DesktopModesModel.js" as Model

Rectangle {
  id: root

  property var conflict: ({})
  property color foreground: Commons.Color.foreground
  signal keepExternal()
  signal restoreBaseline()

  implicitHeight: content.implicitHeight + Commons.Style.space(20)
  radius: Commons.Style.cornerRadius
  color: Qt.alpha(Commons.Color.urgent, 0.1)
  border.width: 1
  border.color: Commons.Color.urgent

  ColumnLayout {
    id: content
    anchors.fill: parent
    anchors.margins: Commons.Style.space(10)
    spacing: Commons.Style.space(7)

    Text {
      textFormat: Text.PlainText
      Layout.fillWidth: true
      text: String(root.conflict.label || root.conflict.id || "Setting")
      color: root.foreground
      font.family: Commons.Style.font.family
      font.pixelSize: Commons.Style.font.body
      font.bold: true
      wrapMode: Text.WordWrap
    }

    Text {
      textFormat: Text.PlainText
      Layout.fillWidth: true
      text: "External value: " + Model.formatValue(root.conflict.current)
        + "  •  Original value: " + Model.formatValue(root.conflict.baseline)
      color: Qt.alpha(root.foreground, 0.78)
      font.family: Commons.Style.font.family
      font.pixelSize: Commons.Style.font.caption
      wrapMode: Text.WordWrap
    }

    RowLayout {
      Layout.fillWidth: true
      spacing: Commons.Style.space(8)

      Ui.Button {
        Layout.fillWidth: true
        text: "Keep external"
        enabled: root.enabled
        focusable: true
        onClicked: root.keepExternal()
      }

      Ui.Button {
        Layout.fillWidth: true
        text: "Restore original"
        enabled: root.enabled
        focusable: true
        onClicked: root.restoreBaseline()
      }
    }
  }
}
