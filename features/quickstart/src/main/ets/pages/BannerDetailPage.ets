import { webview } from '@kit.ArkWeb';
import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';
import { NavConstants } from '../common/NavConstants';
import { BannerModel } from '../model/BannerModel';

@Component
export struct BannerDetailPage {
  @Consume('QuickStartPagePathStack') quickStartPagePathStack: NavPathStack;
  @State bannerModel: BannerModel | null = null;
  private controller: webview.WebviewController = new webview.WebviewController();

  aboutToAppear(): void {
    this.bannerModel = this.quickStartPagePathStack.getParamByName(NavConstants.Nav_BannerDetail)[0] as BannerModel;
  }

  build() {
    NavDestination() {
      Column() {
        Web({ src: this.bannerModel?.url, controller: this.controller })
          .darkMode(WebDarkMode.Auto)
          .domStorageAccess(true)
          .zoomAccess(true)
          .fileAccess(true)
          .mixedMode(MixedMode.All)
          .javaScriptAccess(true)
          .width(Const.FULL_SIZE)
          .layoutWeight(1)
      }
      .width(Const.FULL_SIZE)
      .height(Const.FULL_SIZE)
    }
  }
}