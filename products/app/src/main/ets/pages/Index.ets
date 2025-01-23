import { CourseLearning } from 'learning';
import { KnowledgeMap } from 'map';
import { QuickStartPage } from 'quickstart';
import { CommonConstants as Const } from 'uicomponents/src/main/ets/constants/CommonConstants';

@Entry
@Component
struct Index {
  @State private currentIndex: number = 0
  private tabsController: TabsController = new TabsController();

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
    Tabs({ barPosition: BarPosition.End, controller: this.tabsController }) {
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
    .vertical(false)
    .divider({ strokeWidth: 1, color: $r('app.color.tabs_divider_color') })
    .backgroundColor($r('app.color.project_background_color'))
  }
}