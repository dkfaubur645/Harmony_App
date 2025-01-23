import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';

import { NavConstants } from '../common/NavConstants';
import { ArticleModel } from '../model/ArticleModel';
import { BannerModel } from '../model/BannerModel';
import { Banner } from '../view/Banner';
import { Enablement } from '../view/Enablement';
import { titleBuilder } from '../view/Title';
import { Tutorial } from '../view/Tutorial';
import { ArticleDetailPage } from './ArticleDetailPage';
import { BannerDetailPage } from './BannerDetailPage';

@Component
export struct QuickStartPage {
  @Provide('QuickStartPagePathStack') quickStartPagePathStack: NavPathStack = new NavPathStack();

  @Builder
  quickStartRouter(name: string, param?: ArticleModel | BannerModel) {
    if (name === NavConstants.Nav_ArticleDetail) {
      ArticleDetailPage()
    } else if (name === NavConstants.Nav_BannerDetail) {
      BannerDetailPage()
    }
  }

  build() {
    Navigation(this.quickStartPagePathStack) {
      Column() {
        titleBuilder($r('app.string.quick_start_title'))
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
    .navDestination(this.quickStartRouter)
    .hideTitleBar(true)
    .mode(NavigationMode.Stack)
  }
}