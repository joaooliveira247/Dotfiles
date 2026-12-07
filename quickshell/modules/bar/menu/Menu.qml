import QtQuick
import Quickshell
import qs.modules.bar.components

BarItem {
    MouseArea {
        anchors.fill: parent

        cursorShape: Qt.PointingHandCursor

        onClicked: {
            Quickshell.execDetached(["nwg-drawer", "-c", "7", "-is", "70", "-spacing", "23"]);
        }
    }
}
