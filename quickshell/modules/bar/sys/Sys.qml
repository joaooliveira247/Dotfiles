pragma ComponentBehavior: Bound

import QtQuick
import qs.modules.bar.components
import qs.services

BarSet {
    id: root
    autoBorder: false
    items: [
        BarItem {
            bgColor: "#F3B385"
            text: `${Sys.cpu.temperature}ºC`
            roundTopLeft: true
            roundBottomLeft: true
            iconAfter: ""
        },
        BarItem {
            bgColor: "#89B4FA"
            text: `${Sys.cpu.usage.toFixed(0)}%`
            iconBefore: ""
            leftMargin: -1
        },
        BarItem {
            bgColor: "#E78284"
            text: `${Sys.memory.percentage.toFixed(0)}%`
            iconBefore: "🖴"
            leftMargin: -1
        },
        BarItem {
            id: powerLabel
            bgColor: "#DCE0E8"
            text: `${Power.batteryPercentage}%`
            iconBefore: Power.icon
            leftMargin: -1
            readonly property color defaultColor: "black"
            readonly property color warnColor: "#E78284"
            // change color when charging light pastel blue

            SequentialAnimation {
                id: pulseAnim
                running: Power.batteryWarning
                loops: Animation.Infinite

                ColorAnimation {
                    target: powerLabel
                    property: "textColor"
                    to: powerLabel.warnColor
                    duration: 450
                    easing.type: Easing.InOutSine
                }
                ColorAnimation {
                    target: powerLabel
                    property: "textColor"
                    to: powerLabel.defaultColor
                    duration: 450
                    easing.type: Easing.InOutSine
                }

                onRunningChanged: {
                    if (!running) {
                        powerLabel.textColor = powerLabel.defaultColor;
                    }
                }
            }
        },
        BarSet {
            id: netBar
            property color netColor: "#a3be8c"
            items: [
                BarItem {
                    bgColor: netBar.netColor
                    iconBefore: Networking.getNetEmojiType(Networking.connectionType)
                    leftMargin: -1
                },
                BarItem {
                    bgColor: netBar.netColor
                    text: `${Networking.convertToBits(Networking.down)}`
                    iconBefore: ""
                    leftMargin: -1
                    visible: Networking.connected
                },
                BarItem {
                    bgColor: netBar.netColor
                    text: `${Networking.convertToBits(Networking.up)}`
                    iconBefore: ""
                    leftMargin: -1
                    visible: Networking.connected
                    roundTopRight: true
                    roundBottomRight: true
                },
                BarItem {
                    bgColor: netBar.netColor
                    text: "Disconnected"
                    textColor: "red"
                    roundTopRight: true
                    roundBottomRight: true
                    visible: !Networking.connected
                }
            ]
        }
    ]
}
