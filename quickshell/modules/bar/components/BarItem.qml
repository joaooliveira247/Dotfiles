import QtQuick
import QtQuick.Layouts
import qs.config

Rectangle {
    id: root

    required property color bgColor
    required property string text
    property color textColor
    property int fontSize

    property int horizontalPadding: 10

    property bool roundTopLeft: false
    property bool roundBottomLeft: false
    property bool roundTopRight: false
    property bool roundBottomRight: false

    property int leftMargin: 0
    property int rightMargin: 0

    Layout.preferredWidth: textLabel.implicitWidth + horizontalPadding * 2

    Layout.fillHeight: true

    Layout.leftMargin: leftMargin != 0 ? leftMargin : 0
    Layout.rightMargin: rightMargin != 0 ? rightMargin : 0

    color: bgColor
    border.color: bgColor

    topLeftRadius: roundTopLeft ? Style.defaultRadius : 0
    bottomLeftRadius: roundBottomLeft ? Style.defaultRadius : 0
    topRightRadius: roundTopRight ? Style.defaultRadius : 0
    bottomRightRadius: roundBottomRight ? Style.defaultRadius : 0

    Text {
        id: textLabel
        anchors.centerIn: parent
        font.pixelSize: root.fontSize > 0 ? root.fontSize : Style.fontSize
        font.family: Style.fontFamily
        color: root.textColor !== "" ? root.textColor : "black"
        text: root.text
    }
}
