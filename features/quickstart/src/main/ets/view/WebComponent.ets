import { webview } from '@kit.ArkWeb';
import { CommonConstants as Const } from 'common';
import { ArticleModel } from '../model/ArticleModel';

@Component
export struct WebComponent {
  @Prop articleDetail: ArticleModel | null;
  private webviewController: webview.WebviewController = new webview.WebviewController();

  build() {
    Column() {
      Web({ src: this.articleDetail?.webUrl, controller: this.webviewController })
        .darkMode(WebDarkMode.Auto)
        .domStorageAccess(true)
        .zoomAccess(true)
        .fileAccess(true)
        .mixedMode(MixedMode.All)
        .cacheMode(CacheMode.None)
        .javaScriptAccess(true)
        .width(Const.FULL_SIZE)
        .layoutWeight(1)
    }
  }
}