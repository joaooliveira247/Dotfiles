import qs.modules.bar.components
import qs.config
import qs.services

BarItem {
    id: root
    bgColor: "#DCE0E8"
    iconBefore: Audio.sourceIsMuted ? "󰖁" : "󰕾"
    text: `${Audio.outputVolume}%`
    textColor: Audio.getVolumeColor(Audio.outputVolume)
    iconAfter: Audio.inputIsMuted ? "" : ""
    iconAfterColor: (!Audio.inputIsMuted && Audio.inputUsage) ? "#80EF80" : "Style.fontColor"
}
