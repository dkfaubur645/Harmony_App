import { promptAction } from '@kit.ArkUI';
import app from '@system.app';
import { AppConstants, BreakpointSystem, BreakpointTypeEnum, CommonConstants as Const } from 'common';
import { CourseLearning } from 'learning';
import { KnowledgeMap } from 'map';
import { QuickStartPage } from 'quickstart';

@Entry
@Component
struct Index {
  private breakpointSystem: BreakpointSystem = new BreakpointSystem();
  @StorageProp(AppConstants.HEIGHT_SYSTEM) systemHeight: number = 0;
  @StorageProp(AppConstants.HEIGHT_NAVIGATION) navigationHeight: number = 0;
  @StorageProp(AppConstants.CurrentBreakpoint) currentBreakpoint: string = BreakpointTypeEnum.MD;
  @State private currentIndex: number = 0
  private tabsController: TabsController = new TabsController();

  aboutToAppear() {
    this.breakpointSystem.register();
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }

  @Builder
  tabBarBuilder(title: Resource, targetIndex: number, selectedIcon: Resource, unselectIcon: Resource) {
    Column() {
      Image(this.currentIndex === targetIndex ? selectedIcon : unselectIcon)
        .width(24)
        .height(24)
      Text(title)
        .fontSize(10)
        .fontWeight(500)
        .fontFamily('HarmonyHeiTi-Medium')
        .lineHeight(14)
        .fontColor(
          this.currentIndex === targetIndex ? $r('app.color.tabs_active_color') : $r('app.color.tabs_inactive_color')
        )
        .textAlign(TextAlign.Center)
    }
    .width(Const.FULL_SIZE)
    .height(Const.FULL_SIZE)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .onClick(() => {
      this.currentIndex = targetIndex;
      this.tabsController.changeIndex(targetIndex);
    })
  }

  build() {
    Tabs({
      barPosition: this.currentBreakpoint === BreakpointTypeEnum.LG ? BarPosition.Start : BarPosition.End,
      controller: this.tabsController
    }) {
      TabContent() {
        QuickStartPage()
      }
      .tabBar(this.tabBarBuilder(
        $r('app.string.str_tabs_item_quick_start'),
        0,
        $r("app.media.ic_tab_item_quick_start_on"),
        $r("app.media.ic_tab_item_quick_start_off"))
      )

      TabContent() {
        CourseLearning()
      }
      .tabBar(this.tabBarBuilder(
        $r('app.string.str_tabs_item_learning'),
        1,
        $r("app.media.ic_tab_item_learning_on"),
        $r("app.media.ic_tab_item_learning_off"))
      )

      TabContent() {
        KnowledgeMap()
      }
      .tabBar(this.tabBarBuilder(
        $r('app.string.str_tabs_item_map'),
        2,
        $r("app.media.ic_tab_item_map_on"),
        $r("app.media.ic_tab_item_map_off"))
      )
    }
    .scrollable(false)
    .vertical(this.currentBreakpoint === BreakpointTypeEnum.LG ? true : false)
    .divider({ strokeWidth: 1, color: $r('app.color.tabs_divider_color') })
    .backgroundColor($r('app.color.project_background_color'))
    .padding({ top: px2vp(this.systemHeight), bottom: px2vp(this.navigationHeight) })
  }

  pageTransition() {
    PageTransitionEnter({ type: RouteType.None, duration: 0 })
    PageTransitionExit({ type: RouteType.None, duration: 0 })
  }

  private lastExitTime: number = -1;
  private exitGapTime: number = 2000

  onBackPress() {
    if (-1 == this.lastExitTime) {
      this.lastExitTime = new Date().getTime();
      promptAction.showToast({
        message: $r('app.string.toast_exit_app')
      })
      return true;
    } else {
      let currentTime = new Date().getTime();
      if (currentTime - this.lastExitTime > this.exitGapTime) {
        promptAction.showToast({
          message: $r('app.string.toast_exit_app')
        })
        this.lastExitTime = currentTime;
        return true;
      } else {
        app.terminate();
      }
    }
    return false;
  }
}