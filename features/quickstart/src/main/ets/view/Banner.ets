import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';
import { bufferToString } from 'utils/src/main/ets/util/BufferUtil';
import { NavConstants } from '../common/NavConstants';
import { BannerModel } from '../model/BannerModel';

@Preview
@Component
export struct Banner {
  @Consume('QuickStartPagePathStack') quickStartPagePathStack: NavPathStack;
  @State bannerList: Array<BannerModel> = []

  getBannerDataFromJSON() {
    getContext(this).resourceManager.getRawFileContent('BannerData.json').then(value => {
      let res: string = bufferToString(value);
      this.bannerList = JSON.parse(res) as BannerModel[];
    })
  }

  aboutToAppear(): void {
    this.getBannerDataFromJSON()
  }

  build() {
    Swiper() {
      ForEach(this.bannerList, (item: BannerModel, index: number) => {
        Image($r(item.imageSrc))
          .borderRadius(16)
          .objectFit(ImageFit.Contain)
          .width(Const.FULL_SIZE)
          .padding({ top: 10, left: 16, right: 16 })
          .onClick(() => {
            this.quickStartPagePathStack.pushPathByName(NavConstants.Nav_BannerDetail, item);
          })
      }, (item: BannerModel, index: number) => item.id)
    }
    .autoPlay(true)
    .loop(true)
    .indicator(new DotIndicator()
      .color($r('app.color.banner_indicator_color'))
      .selectedColor($r('app.color.banner_indicator_select_color'))
    )
  }
}