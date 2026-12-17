pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
    id: root
    property var defaultOutput: Pipewire.defaultAudioSink
    property var defaultInput: Pipewire.defaultAudioSource

    property var outputs: []
    property var inputs: []

    property string outputName: defaultOutput?.description ?? ""
    property bool outputIsMuted: defaultOutput?.audio?.muted ?? false
    property int outputVolume: Math.round((defaultOutput?.audio?.volume ?? 0) * 100)

    property bool inputIsMuted: defaultInput?.audio?.muted ?? true
    property bool inputUsage: false

    function updateSources(): void {
        const nodes = Pipewire.nodes;
        root.outputs = nodes?.values.filter(node => node != null && !node.isStream && node.audio && node.isSink);
        root.inputs = nodes?.values.filter(node => node != null && node.type === root.defaultInput.type);
    }

    function getVolumeColor(val) {
        if (val > 80)
            return "#ff007f";
        if (val > 60)
            return "#ff9900";
        if (val > 50)
            return "#ffe600";
        if (val > 30)
            return "#00ff66";
        return "#00f0ff";
    }

    PwObjectTracker {
        objects: [root.defaultOutput, root.defaultInput]
    }

    PwNodePeakMonitor {
        id: peakMonitor
        node: root.defaultInput
        enabled: !root.inputIsMuted

        onPeakChanged: {
            root.inputUsage = peak > 0.6;
        }
    }

    Connections {
        target: Pipewire.nodes

        function onObjectInsertedPost(object, index) {
            root.updateSources();
        }

        function onObjectRemovedPre(object, index) {
            root.updateSources();
        }
    }

    Component.onCompleted: root.updateSources()
}
