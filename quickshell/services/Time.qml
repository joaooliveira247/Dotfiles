pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    readonly property string time: Qt.formatDateTime(clock.date, " hh:mm")

    readonly property string date: Qt.formatDateTime(clock.date, " ddd dd/MM/yyyy")

    readonly property string fullDate: Qt.formatDateTime(clock.date, "dddd, dd.MMMM yyyy")

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }
}
