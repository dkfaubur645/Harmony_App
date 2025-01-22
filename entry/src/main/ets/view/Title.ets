import { CommonConstants as Const } from '../common/constants/CommonConstants';

@Builder
export function titleBuilder(title: string) {
  Text(title)
    .fontSize(24)
    .fontWeight(700)
    .width(Const.FULL_SIZE)
    .textAlign(TextAlign.Center)
    .padding({ top: 10 })
    .fontFamily('HarmonyHeiTi-Bold')
    .lineHeight(32)
}