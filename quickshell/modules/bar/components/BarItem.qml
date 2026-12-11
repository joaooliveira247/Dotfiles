import QtQuick
import Quickshell
import QtQuick.Layouts
import Quickshell.Widgets
import qs.config

Rectangle {
    id: root

    required property color bgColor
    property string text: ""
    property string iconBefore: ""
    property string iconAfter: ""
    property color textColor
    property int fontSize

    property int horizontalPadding: 10

    property bool roundTopLeft: false
    property bool roundBottomLeft: false
    property bool roundTopRight: false
    property bool roundBottomRight: false

    property int leftMargin: 0
    property int rightMargin: 0

    Layout.preferredWidth: contentLabel.implicitWidth + horizontalPadding * 2

    Layout.fillHeight: true

    Layout.leftMargin: leftMargin != 0 ? leftMargin : 0
    Layout.rightMargin: rightMargin != 0 ? rightMargin : 0

    color: bgColor
    border.color: bgColor

    topLeftRadius: roundTopLeft ? Style.defaultRadius : 0
    bottomLeftRadius: roundBottomLeft ? Style.defaultRadius : 0
    topRightRadius: roundTopRight ? Style.defaultRadius : 0
    bottomRightRadius: roundBottomRight ? Style.defaultRadius : 0

    RowLayout {
        id: contentLabel
        spacing: 10
        anchors.fill: parent
        anchors.leftMargin: root.horizontalPadding
        anchors.rightMargin: root.horizontalPadding
        Text {
            id: iconLabelBefore
            font.family: Style.fontFamily
            font.pixelSize: (root.fontSize > 0 ? root.fontSize : Style.fontSize) * 1.2
            color: root.textColor !== "" ? root.textColor : "#161320"
            text: root.iconBefore
            visible: root.iconBefore.length > 0
        }
        Text {
            id: textLabel
            font.pixelSize: root.fontSize > 0 ? root.fontSize : Style.fontSize
            font.family: Style.fontFamily
            color: root.textColor !== "" ? root.textColor : "#161320"
            text: root.text
            visible: root.text.length > 0
        }
        Text {
            id: iconLabelAfter
            font.family: Style.fontFamily
            font.pixelSize: (root.fontSize > 0 ? root.fontSize : Style.fontSize) * 1.2
            text: root.iconAfter
            color: root.textColor !== "" ? root.textColor : "#161320"
            visible: root.iconAfter.length > 0
        }
    }
}
