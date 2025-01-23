import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';
import { NavConstants } from '../common/NavConstants';
import { NavBarItemModel } from '../model/NavBarItemModel';

@Preview
@Component
export struct NavbarItem {
  @Consume('knowledgeMapPageStack') knowledgeMapPageStack: NavPathStack;
  @Prop navBarItem: NavBarItemModel;
  @Link currentNavBarIndex: number;

  build() {
    Row() {
      Text(this.navBarItem.order)
        .fontSize(21)
        .fontFamily('HarmonyHeiTi-Bold')
        .fontColor($r('sys.color.font'))
        .fontWeight(700)
        .textAlign(TextAlign.Start)
        .lineHeight(22)

      Text(this.navBarItem.title)
        .fontSize(16)
        .fontFamily('HarmonyHeiTi-Medium')
        .fontColor($r('sys.color.font'))
        .fontWeight(500)
        .textAlign(TextAlign.Start)
        .lineHeight(22)
        .margin({ left: 8 })

      Blank()

      Image($r('app.media.ic_arrow'))
        .width(12)
        .height(24)
    }
    .width(Const.FULL_SIZE)
    .height(48)
    .borderRadius(16)
    .alignItems(VerticalAlign.Center)
    .padding({ left: 12, right: 12 })
    .backgroundColor(
      this.currentNavBarIndex === Number(this.navBarItem.order) - 1 ? '#1A0A59F7' : Color.Transparent
    )
    .onClick(() => {
      this.currentNavBarIndex = Number(this.navBarItem.order) - 1;
      this.knowledgeMapPageStack.replacePath({ name: NavConstants.Nav_KnowledgeMapContent });
    })
  }
}