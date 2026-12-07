import qs.modules.bar.components
import qs.services

BarSet {
    items: [
        BarItem {
            id: clock
            bgColor: "lightgreen"
            text: Time.time
            rightMargin: -5
        },
        BarItem {
            id: calendar
            bgColor: "lightgreen"
            text: Time.date
            leftMargin: -5
            roundBottomRight: true
            roundTopRight: true
        }
    ]
}