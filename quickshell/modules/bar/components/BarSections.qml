import QtQuick
import QtQuick.Layouts

Item {
    id: root
    anchors.fill: parent
    anchors.topMargin: 5
    anchors.bottomMargin: 5
    anchors.leftMargin: 10
    anchors.rightMargin: 10

    property alias leftBar: leftLayout.data
    property alias centerBar: centerLayout.data
    property alias rightBar: rightLayout.data

    RowLayout {
        id: leftLayout

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom

        spacing: 10
    }

    RowLayout {
        id: centerLayout

        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom

        spacing: 0
    }

    RowLayout {
        id: rightLayout

        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom

        spacing: 10
    }
}
