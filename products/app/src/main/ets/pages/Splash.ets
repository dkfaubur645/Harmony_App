import { router } from '@kit.ArkUI';
import { CommonConstants as Const } from 'common';

@Entry
@Component
export struct Splash {
  @State name: string = '鸿蒙'
  @State title: string = '世界入门版'

  onPageShow() {
    setTimeout(() => {
      router.pushUrl({
        url: 'pages/Index'
      });
    }, 800);
  }

  onPageHide() {
    {
      router.clear();
    }
  }

  build() {
    Stack() {
      Column() {
        Row() {
          Text(this.name)
            .fontSize(45)
            .fontWeight(FontWeight.Bold)
            .width(45)
          Text(this.title)
            .fontSize(20)
            .fontWeight(FontWeight.Normal)
            .width(25)
            .markAnchor({ x: -20, y: -80 })
        }
      }
      .width(Const.FULL_SIZE)
    }
    .height(Const.FULL_SIZE)
    .backgroundColor($r('app.color.project_background_color'))
  }

  pageTransition() {
    PageTransitionEnter({ type: RouteType.None, duration: 0 })
    PageTransitionExit({ type: RouteType.None, duration: 0 })
  }
}