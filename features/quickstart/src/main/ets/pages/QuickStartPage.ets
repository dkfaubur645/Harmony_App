import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';

import { Banner } from '../view/Banner';
import { Enablement } from '../view/Enablement';
import { titleBuilder } from '../view/Title';
import { Tutorial } from '../view/Tutorial';

@Component
export struct QuickStartPage {
  build() {
    Column() {
      titleBuilder('快速入门')
      Scroll() {
        Column() {
          Banner()
          Enablement()
          Tutorial()
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .align(Alignment.TopStart)
    }
    .width(Const.FULL_SIZE)
    .height(Const.FULL_SIZE)
    .backgroundColor($r('app.color.project_background'))
  }
}