pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import qs.modules.bar

Item {
    // u can control autoborder or set it manual if munual is set don't apply solo, it will permit control
    id: root

    property alias items: rowItems.data
    property bool autoBorder: false

    Layout.fillHeight: true
    Layout.preferredWidth: rowItems.implicitWidth

    function applyBorders(): void {
        const items = rowItems.data.filter(item => item instanceof BarItem);

        for (let i = 0; i < items.length; i++) {
            const item = items[i];

            item.roundTopLeft = i === 0;
            item.roundBottomLeft = i === 0;

            item.roundTopRight = i === items.length - 1;
            item.roundBottomRight = i === items.length - 1;
        }
    }

    RowLayout {
        id: rowItems

        anchors.fill: parent
        spacing: 0
    }

    Component.onCompleted: {
        if (root.autoBorder) {
            applyBorders();
        }
    }
}
