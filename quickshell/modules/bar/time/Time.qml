import qs.modules.bar.components
import qs.services

BarSet {
    items: [
        BarItem {
            id: clock
            bgColor: "lightgreen"
            text: Time.time
            iconBefore: ""
            rightMargin: -5
        },
        BarItem {
            id: calendar
            bgColor: "lightgreen"
            text: Time.date
            iconBefore: ""
            leftMargin: -5
            roundBottomRight: true
            roundTopRight: true
        }
    ]
}
