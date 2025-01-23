import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';
import { bufferToString } from 'utils/src/main/ets/util/BufferUtil';
import { NavConstants } from '../common/NavConstants';
import { Section } from '../model/KnowledgeMapContentModel';
import { NavBarItemModel } from '../model/NavBarItemModel';
import { KnowledgeMapContent } from '../view/KnowledgeMapContent';
import { NavbarItem } from '../view/NavbarItem';

@Preview
@Component
export struct KnowledgeMap {
  @Provide('knowledgeMapPageStack') knowledgeMapPageStack: NavPathStack = new NavPathStack();
  @State currentNavBarIndex: number = -1;
  @State sections: Section[] = [];

  @Builder
  PageMap(name: string) {
    if (name === NavConstants.Nav_KnowledgeMapContent) {
      KnowledgeMapContent({ section: this.sections[this.currentNavBarIndex] });
    }
  }

  private getSections() {
    getContext(this).resourceManager.getRawFileContent("MapData.json").then(value => {
      let res: string = bufferToString(value);
      this.sections = JSON.parse(res) as Section[];
    });
  }

  aboutToAppear(): void {
    this.getSections();
  }

  build() {
    Navigation(this.knowledgeMapPageStack) {
      Scroll() {
        Column() {
          Text($r('app.string.map_title'))
            .fontFamily('HarmonyHeiTi-Bold')
            .fontSize(24)
            .fontWeight(700)
            .fontColor(Color.Black)
            .textAlign(TextAlign.Start)
            .lineHeight(32)
            .width(Const.FULL_SIZE)

          Image($r('app.media.knowledge_map_banner'))
            .width(Const.FULL_SIZE)
            .borderRadius(16)
            .margin({ top: 16 })

          Text($r('app.string.map_desc'))
            .fontFamily('HarmonyHeiTi')
            .fontSize(14)
            .fontColor(Color.Black)
            .fontWeight(400)
            .textAlign(TextAlign.Start)
            .margin({ top: 8 })

          List() {
            ForEach(this.sections, (item: Section, index: number) => {
              ListItem() {
                NavbarItem({ navBarItem: (item as NavBarItemModel), currentNavBarIndex: this.currentNavBarIndex })
              }
              .width(Const.FULL_SIZE)
            }, (item: Section) => item.order)
          }
          .width(Const.FULL_SIZE)
          .margin({ top: 24 })
        }
        .padding({
          top: 12,
          bottom: 12,
          right: 16,
          left: 16
        })
      }
      .backgroundColor($r('app.color.project_background'))
      .align(Alignment.TopStart)
      .constraintSize({ minHeight: Const.FULL_SIZE })
      .edgeEffect(EdgeEffect.Spring)
    }
    .hideTitleBar(true)
    .mode(NavigationMode.Stack)
    .navDestination(this.PageMap)
  }
}