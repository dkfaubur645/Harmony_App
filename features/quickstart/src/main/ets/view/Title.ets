import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';

@Builder
export function titleBuilder(title: Resource) {
  Text(title)
    .fontSize(24)
    .fontWeight(700)
    .width(Const.FULL_SIZE)
    .textAlign(TextAlign.Start)
    .padding({ top: 10, left: 16 })
    .fontFamily('HarmonyHeiTi-Bold')
    .lineHeight(32)
}