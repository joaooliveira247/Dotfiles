pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property list<string> updates: []
    property int updatesCount: 0

    Process {
        id: updateProc
        command: ["sh", "-c", "checkupdates"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                const output = this.text.trim();
                root.updates = output ? output.replace("->", " ").split("\n") : [];
                root.updatesCount = root.updates.length;
            }
        }
    }

    Timer {
        id: updateTimer
        interval: 5 * 60 * 1000
        running: true
        onTriggered: updateProc.running = true
    }
}
