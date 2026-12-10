pragma Singleton

import Quickshell
import QtQuick

Singleton {
    readonly property string defaultConfig: Qt.resolvedUrl("../config.json")
    readonly property string userConfig: Quickshell.env("HOME") + "/.config/shell/config.json"
    readonly property string basePath: Quickshell.shellDir
    readonly property string fonts: Qt.resolvedUrl("../assets/fonts/")
}
