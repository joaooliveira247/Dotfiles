import qs.modules.bar.components
import qs.services

BarItem {
    bgColor: "#FFEE8C"
    text: Updates.updatesCount
    iconAfter: Updates.updatesCount > 0 ? "󱍷" : "󰕥"
    roundTopLeft: true
    roundBottomLeft: true
}