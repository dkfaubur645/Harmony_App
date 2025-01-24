import { emitter } from '@kit.BasicServicesKit';
import { CommonConstants as Const, Speaker } from 'common';

@Component
export struct Header {
  @State isClicked: boolean = false;
  private speaker: Speaker = new Speaker();
  private content: string = '余承东邀请你开启鸿蒙体验之旅 欢迎来到HarmonyOS世界';

  aboutToAppear(): void {
    emitter.on('eventId', () => {
      this.isClicked = false;
    });
  }

  aboutToDisappear(): void {
    this.speaker?.shutdownEngine();
  }

  build() {
    Row() {
      Text($r('app.string.quick_start_title'))
        .fontSize(24)
        .fontWeight(700)
        .textAlign(TextAlign.Start)
        .fontFamily('HarmonyHeiTi-Bold')
        .lineHeight(32)

      Image(this.isClicked ? $r('app.media.ic_AI_read_on') : $r('app.media.ic_AI_read_normal'))
        .width(40)
        .height(40)
        .onClick(() => {
          this.isClicked = !this.isClicked;

          if (this.isClicked === true) {
            this.speaker.startSpeak(this.content)
          } else {
            this.speaker.stopSpeak()
          }
        })
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .padding({ left: 16, right: 16 })
    .height(56)
    .width(Const.FULL_SIZE)
  }
}