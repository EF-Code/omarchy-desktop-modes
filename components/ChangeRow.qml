import QtQuick
import QtQuick.Layouts
import qs.Commons as Commons
import "../DesktopModesModel.js" as ModelText

Item {
  id: root

  property var change: ({})
  property color foreground: Commons.Color.foreground

  implicitHeight: row.implicitHeight + Commons.Style.space(10)

  RowLayout {
    id: row
    anchors.fill: parent
    spacing: Commons.Style.space(10)

    ColumnLayout {
      Layout.fillWidth: true
      spacing: Commons.Style.space(2)

      Text {
        textFormat: Text.PlainText
        Layout.fillWidth: true
        text: String(root.change.label || root.change.id || "Setting")
        color: root.foreground
        font.family: Commons.Style.font.family
        font.pixelSize: Commons.Style.font.body
        elide: Text.ElideRight
      }

      Text {
        textFormat: Text.PlainText
        Layout.fillWidth: true
        text: String(root.change.scope || "")
        color: Qt.alpha(root.foreground, 0.68)
        font.family: Commons.Style.font.family
        font.pixelSize: Commons.Style.font.caption
        elide: Text.ElideRight
      }
    }

    Text {
      textFormat: Text.PlainText
      Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
      text: ModelText.changeText(root.change)
      color: root.change.status === "unsupported" || root.change.status === "unavailable" || root.change.status === "error"
        ? Commons.Color.urgent : root.foreground
      font.family: Commons.Style.font.family
      font.pixelSize: Commons.Style.font.caption
      horizontalAlignment: Text.AlignRight
      wrapMode: Text.WordWrap
    }
  }

}
