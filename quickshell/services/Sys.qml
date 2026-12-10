pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick
import qs.config

Singleton {
    id: root

    property var memory: ({
            total: 0,
            usage: 0,
            available: 0,
            percentage: 0
        })

    property var sys: ({
            host: "",
            os: "",
            kernel: ""
        })

    property var cpu: ({
            modelName: "",
            topology: {
                physical: 0,
                logical: 0
            },
            usage: 0,
            temperature: 0,
            cores: []
        })

    property var disks: []

    property var profile: ({
            uptime: 0,
            uptimeFormated: "",
            bootTime: "",
            homeDir: "",
            username: "",
            name: ""
        })

    Process {
        id: sysinfoProc
        command: ["sh", "-c", `${Paths.basePath}/scripts/sysinfo`]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                const raw = this.text.trim();
                if (!raw)
                    return;

                const parser = JSON.parse(raw);

                if (parser.memory) {
                    root.memory = Object.assign({}, root.memory, parser.memory);
                }
                if (parser.system) {
                    root.sys = Object.assign({}, root.sys, parser.system);
                }
                if (parser.cpu) {
                    root.cpu = Object.assign({}, root.cpu, parser.cpu);
                }
                if (parser.disk) {
                    root.disks = Array.isArray(parser.disk) ? parser.disk.slice() : root.disks;
                }
                if (parser.profile) {
                    root.profile = Object.assign({}, root.profile, parser.profile);
                }
            }
        }
    }

    Timer {
        interval: 4000
        running: true
        onTriggered: sysinfoProc.running = true
    }
}
