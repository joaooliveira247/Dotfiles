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
                let parser = JSON.parse(this.text);

                Object.assign(root.memory, parser.memory);
                Object.assign(root.sys, parser.system);
                Object.assign(root.cpu, parser.cpu);
                Object.assign(root.disks, parser.disk);
                Object.assign(root.profile, parser.profile);
                console.log(JSON.stringify(root.disks));
            }
        }
    }
}
