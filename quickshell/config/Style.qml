pragma Singleton

import Quickshell
import QtQuick

Singleton {
    readonly property FontLoader font: FontLoader {
        source: Paths.fonts + "JetBrainsMonoNLNerdFontPropo-Regular.ttf"
    }
    property string fontFamily: font.name
    property int fontSize: 14
    property color fontColor: "#161320"
    
    property color bgTransparentFontColor: "#FAF8F6"
    property int iconSize: 22
    property string bgColor: "#B8202D43"
    property int defaultRadius: 10
}
