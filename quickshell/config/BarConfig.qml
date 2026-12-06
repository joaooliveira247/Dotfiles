pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root
    property int height: 40
    property string position: "top"

    property var anchors: ({
            top: position === "top",
            bottom: position === "bottom",
            right: true,
            left: true
        })

    function syncFromMainConfig(): void {
        const src = Config.bar;

        if (!src)
            return;

        if (src.height !== undefined && src.height !== null)
            root.height = Number(src.height);

        if (src.position !== undefined && src.position !== null && ["top", "bottom"].includes(src.position))
            root.position = String(src.position);
    }

    Connections {
        target: Config
        function onBarUpdated() {
            root.syncFromMainConfig();
        }
    }

    Component.onCompleted: {
        root.syncFromMainConfig();
    }
}
