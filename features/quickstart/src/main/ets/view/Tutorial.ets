import { BreakpointType, BreakpointTypeEnum, bufferToString, CommonConstants as Const, NavConstants } from 'common';
import { ArticleModel } from '../model/ArticleModel';

@Preview
@Component
export struct Tutorial {
  @Consume('QuickStartPagePathStack') quickStartPagePathStack: NavPathStack;
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointTypeEnum.MD;
  @State tutorialList: Array<ArticleModel> = [];

  getTutorialDataFromJSON() {
    getContext(this).resourceManager.getRawFileContent('TutorialData.json').then(value => {
      let res: string = bufferToString(value);
      this.tutorialList = JSON.parse(res) as ArticleModel[];
    })
  }

  aboutToAppear(): void {
    this.getTutorialDataFromJSON()
  }

  build() {
    Column() {
      Text($r('app.string.quick_start_tutorial_title'))
        .fontColor($r('sys.color.font'))
        .fontSize(16)
        .fontWeight(500)
        .fontFamily('HarmonyHeiTi-medium')
        .textAlign(TextAlign.Start)
        .padding({ left: 16 })
        .margin({ bottom: 8.5 })

      List({ space: 12 }) {
        ForEach(this.tutorialList, (item: ArticleModel) => {
          ListItem() {
            TutorialItem({ tutorialItem: item })
              .onClick(() => {
                this.quickStartPagePathStack.pushPathByName(NavConstants.Nav_ArticleDetail, item)
              })
          }
        }, (item: ArticleModel) => item.id)
      }
      .scrollBar(BarState.Off)
      .padding({ left: 16, right: 16 })
      .lanes(
        new BreakpointType<number>({ sm: 1, md: 2, lg: 3 }).getValue(this.currentBreakpoint),
        new BreakpointType<number>({ sm: 0, md: 12, lg: 16 }).getValue(this.currentBreakpoint)
      )
    }
    .margin({ top: 18 })
    .alignItems(HorizontalAlign.Start)
  }
}

@Component
export struct TutorialItem {
  @Prop tutorialItem: ArticleModel;

  build() {
    Row() {
      Column() {
        Text(this.tutorialItem.title)
          .height(19)
          .width(Const.FULL_SIZE)
          .fontSize(14)
          .textAlign(TextAlign.Start)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(1)
          .fontWeight(400)
          .margin({ top: 4 })
        Text(this.tutorialItem.brief)
          .height(32)
          .width(Const.FULL_SIZE)
          .fontSize(12)
          .textAlign(TextAlign.Start)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(2)
          .fontWeight(400)
          .fontColor('rgba(0, 0, 0, 0.6)')
          .margin({ top: 5 })
      }
      .height(Const.FULL_SIZE)
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      .margin({ right: 12 })

      Image($r(this.tutorialItem.imageSrc))
        .height(64)
        .width(108)
        .borderRadius(16)
        .objectFit(ImageFit.Cover)
    }
    .width(Const.FULL_SIZE)
    .height(88)
    .borderRadius(16)
    .backgroundColor($r('app.color.tutorial_item_background'))
    .padding(12)
    .alignItems(VerticalAlign.Top)
  }
}