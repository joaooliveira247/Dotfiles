pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Services.UPower

Singleton {
    id: root

    property bool hasBattery: UPower.displayDevice !== null && UPower.displayDevice.type === UPowerDeviceType.Battery

    property real batteryPercentage: UPower.displayDevice.percentage * 100
    property bool batteryWarning: batteryPercentage < 20

    property bool isCharging: UPower.displayDevice.state === UPowerDeviceState.Charging
    property bool isPlugged: UPower.displayDevice.state === UPowerDeviceState.FullyCharged && UPower.onBattery === false
    property bool onBattery: UPower.onBattery
    property string state: UPower.displayDevice.state
    property string icon: batteryIcon(batteryPercentage)
    property int timeToFull: UPower.displayDevice.timeToFull
    property int timeToEmpty: UPower.displayDevice.timeToEmpty

    function getBatteryState(state, onBattery): string {
        switch (state) {
        case 1:
            return "Charging";
        case 2:
            return "Discharging";
        case 3:
            return "Empty";
        case 4:
            return "Full Charged";
        case 5:
            return "Pending Charge";
        default:
            return onBattery ? "On Battery" : "Plugged";
        }
    }

    function batteryIcon(percentage: real): string {
        if (percentage <= 20) {
            return " ";
        } else if (percentage > 20 && percentage <= 40) {
            return " ";
        } else if (percentage > 40 && percentage <= 60) {
            return " ";
        } else if (percentage > 60 && percentage <= 80) {
            return " ";
        } else {
            return " ";
        }
    }

    Component.onCompleted: {
        console.log(root.hasBattery);
    }
}
