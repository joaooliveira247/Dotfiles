import QtQuick
import Quickshell
import qs.modules.bar.components

BarItem {
    text: "󰣇"
    fontSize: 20
    bgColor: "black"
    textColor: "#1793d1"
    roundTopLeft: true
    roundBottomLeft: true
    MouseArea {
        anchors.fill: parent

        cursorShape: Qt.PointingHandCursor

        onClicked: {
            Quickshell.execDetached(["nwg-drawer", "-c", "7", "-is", "70", "-spacing", "23"]);
        }
    }
}
