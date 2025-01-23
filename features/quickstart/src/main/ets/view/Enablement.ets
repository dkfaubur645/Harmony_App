import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';
import { bufferToString } from 'utils/src/main/ets/util/BufferUtil';
import { NavConstants } from '../common/NavConstants';
import { ArticleModel } from '../model/ArticleModel';

@Preview
@Component
export struct Enablement {
  @Consume('QuickStartPagePathStack') quickStartPagePathStack: NavPathStack;
  @State enablementList: Array<ArticleModel> = [];

  getEnablementDataFromJSON() {
    getContext(this).resourceManager.getRawFileContent('EnablementData.json').then(value => {
      let res: string = bufferToString(value);
      this.enablementList = JSON.parse(res) as ArticleModel[];
    })
  }

  aboutToAppear(): void {
    this.getEnablementDataFromJSON()
  }

  build() {
    Column() {
      Text($r('app.string.quick_start_enablement_title'))
        .fontColor($r('sys.color.font'))
        .fontSize(16)
        .fontWeight(500)
        .fontFamily('HarmonyHeiTi-medium')
        .textAlign(TextAlign.Start)
        .padding({ left: 16 })
        .margin({ bottom: 8.5 })

      Grid() {
        ForEach(this.enablementList, (item: ArticleModel, index: number) => {
          GridItem() {
            EnablementItem({ enablementItem: item })
              .onClick(() => {
                this.quickStartPagePathStack.pushPathByName(NavConstants.Nav_ArticleDetail, item)
              })
          }
        }, (item: ArticleModel) => item.id)
      }
      .rowsTemplate('1rf')
      .columnsGap(8)
      .scrollBar(BarState.Off)
      .height(169)
      .padding({ top: 2, left: 16, right: 16 })
    }
    .margin({ top: 18 })
    .alignItems(HorizontalAlign.Start)
  }
}

@Component
export struct EnablementItem {
  @Prop enablementItem: ArticleModel;

  build() {
    Column() {
      Image($r(this.enablementItem.imageSrc))
        .width(Const.FULL_SIZE)
        .objectFit(ImageFit.Cover)
        .height(96)
        .borderRadius({
          topLeft: 16,
          topRight: 16
        })
      Text(this.enablementItem.title)
        .height(19)
        .width(Const.FULL_SIZE)
        .fontSize(14)
        .textAlign(TextAlign.Start)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(1)
        .fontWeight(400)
        .padding({ left: 12, right: 12 })
        .margin({ top: 8 })
      Text(this.enablementItem.brief)
        .height(32)
        .width(Const.FULL_SIZE)
        .fontSize(12)
        .textAlign(TextAlign.Start)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(2)
        .fontWeight(400)
        .fontColor('rgba(0, 0, 0, 0.6)')
        .padding({ left: 12, right: 12 })
        .margin({ top: 2 })
    }
    .width(160)
    .height(169)
    .borderRadius(16)
    .backgroundColor($r('app.color.enablement_item_background'))
  }
}