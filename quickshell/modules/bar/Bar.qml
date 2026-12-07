import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.config
import qs.services
import qs.modules.bar.components
import qs.modules.bar.menu
import qs.modules.bar.time

Variants {
    model: Quickshell.screens
    delegate: PanelWindow {
        id: root

        required property var modelData
        screen: modelData

        anchors {
            top: BarConfig.anchors.top
            bottom: BarConfig.anchors.bottom
            left: BarConfig.anchors.left
            right: BarConfig.anchors.right
        }

        implicitHeight: BarConfig.height
        color: Style.bgColor

        BackgroundEffect.blurRegion: Region {
            item: root.contentItem
        }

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
}
