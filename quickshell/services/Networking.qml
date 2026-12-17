pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    //Connection state
    property bool connected: false
    property string connectionName: ""
    property string connectionType: ""
    property string interfaceName: ""
    property int callMonitor: 0

    // IP Address
    property string ipv4: ""
    property string ipv6: ""

    // Wi-Fi
    property int signal: 0
    property real signalDbm: 0
    property int frequencyMhz: 0

    // Speed
    property real down: 0
    property real up: 0
    property double lastSampleTime: 0

    property double previousRx: -1
    property double previousTx: -1

    function updateNetSpeed(rx, tx): void {
        const now = Date.now();
        if (root.previousRx < 0 || root.previousTx < 0 || root.lastSampleTime === 0) {
            root.previousRx = rx;
            root.previousTx = tx;
            root.lastSampleTime = now;
            return;
        }

        const elapsedSec = (now - root.lastSampleTime) / 1000;
        if (elapsedSec <= 0)
            return;

        root.down = (rx - root.previousRx) / elapsedSec;
        root.up = (tx - root.previousTx) / elapsedSec;

        root.previousRx = rx;
        root.previousTx = tx;
        root.lastSampleTime = now;
    }

    //TODO: function to convert byte/s to mb/s, function to get emoji of conn and function to update values when nmcli monitor update

    function convertToBits(bytesPerSec): string {
        const bits = Number(bytesPerSec) * 8;
        if (!Number.isFinite(bits) || bits <= 0)
            return "0 kb/s";
        if (bits < 1000 * 1000)
            return `${(bits / 1000).toFixed(1)} kb/s`;
        return `${(bits / (1000 * 1000)).toFixed(1)} Mb/s`;
    }

    function getNetEmojiType(netType: string): string {
        if (netType === "wifi" || netType === "802-11-wireless") {
            return "";
        } else if (netType === "ethernet" || netType === "802-3-ethernet") {
            return "󰈁";
        } else {
            return " ";
        }
    }

    function resetSpeedStats(): void {
        root.down = 0;
        root.up = 0;
        root.lastSampleTime = 0;
        root.previousRx = -1;
        root.previousTx = -1;
    }

    function refreshState(): void {
        if (!stateProc.running) {
            stateProc.running = true;
        }
    }

    function refreshIpStats(): void {
        if (!ipProc.running) {
            ipProc.running = true;
        }
    }

    function refreshWifiStats(): void {
        if (!wifiInfoProc.running && (root.connectionType === 'wifi' || root.connectionType === '802-11-wireless')) {
            wifiInfoProc.running = true;
        }
    }

    Process {
        id: stateProc

        command: ["sh", "-c", "nmcli -t -f NAME,TYPE,DEVICE connection show --active | grep -E 'wifi|ethernet|802-11-wireless|802-3-ethernet'"]
        running: false

        stdout: StdioCollector {
            onStreamFinished: {
                let text = this.text.trim();
                if (!text) {
                    root.connected = false;
                    root.connectionName = "";
                    root.connectionType = "";
                    root.interfaceName = "";
                    root.resetSpeedStats();
                    return;
                }

                let firstLine = text.split("\n")[0];
                let result = firstLine.split(":");
                const nextIface = result[2] ?? "";

                if (nextIface !== root.interfaceName) {
                    root.resetSpeedStats();
                }

                root.connected = true;
                root.connectionName = result[0] ?? "";
                root.connectionType = result[1] ?? "";
                root.interfaceName = nextIface;
            }
        }
    }

    Process {
        id: nmcliMonitor

        command: ["nmcli", "monitor"]
        running: root.connected

        stdout: SplitParser {
            onRead: data => {
                debounceTimer.restart();
            }
        }

        onExited: (exitCode, exitStatus) => {
            if (root.connected) {
                root.refreshState();
            }
        }
    }

    FileView {
        id: speedFile
        path: "/proc/net/dev"
        watchChanges: false

        onLoaded: {
            const lines = this.text().split("\n");
            const interfacePrefix = `${root.interfaceName}:`;

            for (const line of lines) {
                const clean = line.trim();

                if (!clean.startsWith(interfacePrefix)) {
                    continue;
                }

                const stats = clean.slice(interfacePrefix.length).trim().split(" ").filter(Boolean);

                if (stats.length < 10) {
                    return;
                }
                const rx = Number(stats[0]);
                const tx = Number(stats[8]);
                root.updateNetSpeed(rx, tx);
            }
        }
    }

    Process {
        id: ipProc
        command: ["sh", "-c", `nmcli -t -g IP4.ADDRESS,IP6.ADDRESS dev show ${root.interfaceName}`]
        running: false

        stdout: StdioCollector {
            onStreamFinished: {
                const result = this.text.trim();
                if (!result) {
                    return;
                }
                const lines = result.split("\n");
                root.ipv4 = lines[0];
                root.ipv6 = lines[1];
            }
        }
    }

    Process {
        id: wifiInfoProc
        command: ["sh", "-c", "nmcli -t -f active,freq,signal,band dev wifi | grep 'yes'"]
        running: false

        stdout: StdioCollector {
            onStreamFinished: {
                if (!this.text) {
                    root.frequencyMhz = 0;
                    root.signal = 0;
                    root.signalDbm = 0;
                    return;
                }
                const result = this.text.trim().split(":");
                root.frequencyMhz = Number(result[1].split(" ")[0]);
                root.signal = Number(result[2]);
                root.signalDbm = result[3].split(" ")[0];
            }
        }
    }

    Timer {
        id: debounceTimer
        interval: 2000
        repeat: false
        onTriggered: {
            root.refreshState();
            root.refreshIpStats();
            root.refreshWifiStats();
            console.log("networking", root.ipv4, root.ipv6);
        }
    }

    Timer {
        // start state proc, while connected is false, when true pass responsability for nmcli monitor
        id: stateFallbackTimer
        interval: root.connected ? 15000 : 4000
        running: true
        repeat: true
        onTriggered: root.refreshState()
    }

    Timer {
        id: speedTimer
        interval: 10000
        running: root.connected
        repeat: true
        triggeredOnStart: true
        onTriggered: speedFile.reload()
    }

    Component.onCompleted: {
        root.refreshState();
    }
}
