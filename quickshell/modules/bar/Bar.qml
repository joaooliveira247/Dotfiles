import Quickshell
import QtQuick
import qs.config
import qs.services
import qs.modules.bar.components
import qs.modules.bar.menu
import qs.modules.bar.time

PanelWindow {
    anchors {
        top: BarConfig.anchors.top
        bottom: BarConfig.anchors.bottom
        left: BarConfig.anchors.left
        right: BarConfig.anchors.right
    }

    implicitHeight: BarConfig.height

    BarSections {
        leftBar: [
            BarSet {
                items: [
                    Menu {
                        text: "󰣇"
                        fontSize: 20
                        bgColor: "black"
                        textColor: "#1793d1"
                        roundTopLeft: true
                        roundBottomLeft: true
                    },
                    Time {}
                ]
            }
        ]
    }
}
