pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property string activePath: ""

    property alias bar: adapter.bar
    signal barUpdated

    Process {
        id: checkUserConfig
        command: ["test", "-f", Paths.userConfig]
        running: true

        onExited: exitCode => {
            if (exitCode === 0) {
                root.activePath = Paths.userConfig;
            } else {
                console.info("Using default config in", Paths.defaultConfig);
                root.activePath = Paths.defaultConfig;
            }
        }
    }

    FileView {
        id: fileView
        path: root.activePath

        watchChanges: true

        onFileChanged: reload()

        onAdapterUpdated: writeAdapter()

        JsonAdapter {
            id: adapter

            property JsonObject bar: JsonObject {
                property int height: 42
                property string position: "top"
            }
            property JsonObject widgets: JsonObject {
                property JsonObject github: JsonObject {
                    property string username: ""
                }
                property JsonObject profile: JsonObject {
                    property string userPic: ""
                }
            }
        }
    }

    Connections {
        target: adapter.bar

        function onHeightChanged() {
            root.barUpdated();
        }
        function onPositionChanged() {
            root.barUpdated();
        }
    }
}
