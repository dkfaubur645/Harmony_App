import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';
import { KnowledgeBaseItem, Material, Section, TypeMapIcon } from '../model/KnowledgeMapContentModel';

@Component
export struct KnowledgeMapContent {
  @Prop section: Section;
  private scroller: Scroller = new Scroller();

  @Builder
  KnowledgeBlock(material: Material) {
    Column() {
      Text(material.subtitle)
        .fontFamily('HarmonyHeiTi-Medium')
        .fontSize(14)
        .fontWeight(500)
        .margin({ bottom: 8 })

      List({ space: 12 }) {
        ForEach(material.knowledgeBase, (item: KnowledgeBaseItem, index: number) => {
          ListItem() {
            this.KnowledgeBlockLine(item)
          }
        }, (item: KnowledgeBaseItem, index: number) => item.title)
      }
      .backgroundColor(Color.White)
      .borderRadius(16)
      .padding({ left: 12, right: 12 })
      .divider({
        strokeWidth: 0.5,
        startMargin: 40,
        endMargin: 0,
        color: $r('app.color.knowledge_block_divider_color')
      })
    }
    .width(Const.FULL_SIZE)
    .margin({ top: 28 })
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  KnowledgeBlockLine(knowledgeBaseItem: KnowledgeBaseItem) {
    Row() {
      Image($r(TypeMapIcon[knowledgeBaseItem.type]))
        .width(20)
        .height(20)

      Column() {
        Text(knowledgeBaseItem.title)
          .fontFamily('HarmonyHeiTi-Medium')
          .fontSize(16)
          .fontWeight(500)

        Text(knowledgeBaseItem.type)
          .fontFamily('HarmonyHeiTi')
          .fontSize(14)
          .fontWeight(400)
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 20 })

      Blank()

      Image($r('app.media.ic_arrow'))
        .width(12)
        .height(24)
    }
    .width(Const.FULL_SIZE)
    .height(64)
    .alignItems(VerticalAlign.Center)
  }

  build() {
    NavDestination() {
      Scroll(this.scroller) {
        Column() {
          Text(this.section?.title)
            .fontFamily('HarmonyHeiTi-Bold')
            .fontSize(20)
            .fontWeight(700)
            .fontColor(Color.Black)
            .textAlign(TextAlign.Start)
            .lineHeight(28)
            .width(Const.FULL_SIZE)

          Text(this.section?.brief)
            .fontFamily('HarmonyHeiTi')
            .fontSize(14)
            .fontWeight(400)
            .fontColor(Color.Black)
            .textAlign(TextAlign.JUSTIFY)
            .margin({ top: 8 })
            .width(Const.FULL_SIZE)

          ForEach(this.section?.materials, (material: Material) => {
            this.KnowledgeBlock(material)
          }, (material: Material, index: number) => material.subtitle)
        }
        .alignItems(HorizontalAlign.Start)
        .padding({
          top: 12,
          bottom: 12,
          left: 16,
          right: 16
        })
      }
      .align(Alignment.TopStart)
      .constraintSize({ minHeight: Const.FULL_SIZE })
      .edgeEffect(EdgeEffect.Spring)
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Auto)
      .backgroundColor($r('app.color.project_background'))
    }
    .hideTitleBar(true)
  }
}