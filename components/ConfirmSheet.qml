import QtQuick
import QtQuick.Layouts
import qs.Commons as Commons
import qs.Ui as Ui
Rectangle {
  id: root

  property string title: "Confirm"
  property string message: ""
  property color foreground: Commons.Color.foreground
  signal accepted()
  signal rejected()

  implicitHeight: content.implicitHeight + Commons.Style.space(20)
  radius: Commons.Style.cornerRadius
  color: Commons.Color.menu.background
  border.width: 1
  border.color: Commons.Color.menu.border

  ColumnLayout {
    id: content
    anchors.fill: parent
    anchors.margins: Commons.Style.space(10)
    spacing: Commons.Style.space(8)

    Text {
      textFormat: Text.PlainText
      Layout.fillWidth: true
      text: root.title
      color: root.foreground
      font.family: Commons.Style.font.family
      font.pixelSize: Commons.Style.font.body
      font.bold: true
    }

    Text {
      textFormat: Text.PlainText
      Layout.fillWidth: true
      text: root.message
      color: Qt.alpha(root.foreground, 0.8)
      font.family: Commons.Style.font.family
      font.pixelSize: Commons.Style.font.caption
      wrapMode: Text.WordWrap
    }

    RowLayout {
      Layout.alignment: Qt.AlignRight
      spacing: Commons.Style.space(8)

      Ui.Button {
        text: "Cancel"
        focusable: true
        onClicked: root.rejected()
      }
      Ui.Button {
        text: "Confirm"
        focusable: true
        onClicked: root.accepted()
      }
    }
  }
}
