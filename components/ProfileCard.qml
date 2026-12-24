import QtQuick
import QtQuick.Layouts
import qs.Commons as Commons
import "../DesktopModesModel.js" as Model

Rectangle {
  id: root

  property var profile: ({})
  property bool selected: false
  property bool active: false
  property color foreground: Commons.Color.foreground
  signal clicked()

  implicitWidth: Commons.Style.space(180)
  implicitHeight: Commons.Style.space(112)
  clip: true
  radius: Commons.Style.cornerRadius
  color: selected ? Qt.alpha(Commons.Color.accent, 0.18) : Qt.alpha(foreground, 0.05)
  border.width: selected ? 2 : 1
  border.color: selected ? Commons.Color.accent : Qt.alpha(foreground, 0.22)

  ColumnLayout {
    anchors.fill: parent
    anchors.margins: Commons.Style.space(10)
    spacing: Commons.Style.space(3)

    RowLayout {
      Layout.fillWidth: true
      Text {
        textFormat: Text.PlainText
        text: Model.profileGlyph(root.profile)
        color: root.selected ? Commons.Color.accent : root.foreground
        font.family: Commons.Style.font.family
        font.pixelSize: Commons.Style.font.subtitle
      }
      Text {
        textFormat: Text.PlainText
        Layout.fillWidth: true
        text: String(root.profile.name || "Profile")
        color: root.foreground
        font.family: Commons.Style.font.family
        font.pixelSize: Commons.Style.font.body
        font.bold: true
        elide: Text.ElideRight
      }
      Text {
        textFormat: Text.PlainText
        visible: root.active
        text: "ACTIVE"
        color: Commons.Color.accent
        font.family: Commons.Style.font.family
        font.pixelSize: Commons.Style.font.caption
        font.bold: true
      }
    }

    Text {
      textFormat: Text.PlainText
      Layout.fillWidth: true
      text: String(root.profile.description || "")
      color: Qt.alpha(root.foreground, 0.7)
      font.family: Commons.Style.font.family
      font.pixelSize: Commons.Style.font.caption
      wrapMode: Text.WordWrap
      maximumLineCount: 2
      elide: Text.ElideRight
    }

    Flow {
      Layout.fillWidth: true
      spacing: Commons.Style.space(4)
      Repeater {
        model: Model.profileEffects(root.profile)
        Rectangle {
          required property string modelData
          implicitWidth: chipText.implicitWidth + Commons.Style.space(10)
          implicitHeight: chipText.implicitHeight + Commons.Style.space(5)
          radius: height / 2
          color: Qt.alpha(root.foreground, 0.08)
          Text {
            textFormat: Text.PlainText
            id: chipText
            anchors.centerIn: parent
            text: modelData
            color: Qt.alpha(root.foreground, 0.76)
            font.family: Commons.Style.font.family
            font.pixelSize: Commons.Style.font.caption
          }
        }
      }
    }
  }

  MouseArea {
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    onClicked: root.clicked()
  }
}
