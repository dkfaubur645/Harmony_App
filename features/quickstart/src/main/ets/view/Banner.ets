import { BreakpointType, BreakpointTypeEnum, bufferToString, CommonConstants as Const, NavConstants } from 'common';
import { BannerModel } from '../model/BannerModel';

@Preview
@Component
export struct Banner {
  @Consume('QuickStartPagePathStack') quickStartPagePathStack: NavPathStack;
  @StorageProp('currentBreakpoint') currentBreakpoint: string = BreakpointTypeEnum.MD;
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
    .displayCount(new BreakpointType({ sm: 1, md: 2, lg: 2 }).getValue(this.currentBreakpoint))
    .indicator(
      this.currentBreakpoint === BreakpointTypeEnum.SM
        ? Indicator.dot()
        .color($r('app.color.banner_indicator_color'))
        .selectedColor($r('app.color.banner_indicator_select_color')) : false
    )
    .displayMode(SwiperDisplayMode.STRETCH)
    .nextMargin(new BreakpointType<Length>({ sm: 0, md: 12, lg: 266 }).getValue(this.currentBreakpoint))
  }
}