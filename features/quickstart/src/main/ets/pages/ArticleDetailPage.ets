import { emitter } from '@kit.BasicServicesKit';
import { CommonConstants as Const, NavConstants, Speaker } from 'common';
import { ArticleModel } from '../model/ArticleModel';
import { WebComponent } from '../view/WebComponent';

@Preview
@Component
export struct ArticleDetailPage {
  @Consume('QuickStartPagePathStack') quickStartPagePathStack: NavPathStack;
  @State articleDetail: ArticleModel | null = null;
  @State isClicked: boolean = false;
  private speaker: Speaker = new Speaker();

  private onSpeakEnd: () => void = (): void => {
    this.isClicked = false;
  };

  aboutToAppear(): void {
    this.articleDetail = this.quickStartPagePathStack.getParamByName(NavConstants.Nav_ArticleDetail)[0] as ArticleModel;
    emitter.on("eventId", this.onSpeakEnd);
  }

  aboutToDisappear(): void {
    emitter.off("eventId", this.onSpeakEnd);
    this.speaker?.shutdownEngine();
  }

  @Builder
  title() {
    Text("标题居中测试")
      .fontSize(16)
      .fontColor(Color.Black)
      .fontWeight(700)
      .maxLines(1)
      .textOverflow({ overflow: TextOverflow.Ellipsis })
      .ellipsisMode(EllipsisMode.END)
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('app.media.ic_back'))
            .width(40)
            .height(40)
            .onClick(() => {
              this.quickStartPagePathStack.pop()
            })

          Text(this.articleDetail?.title)
            .fontFamily('HarmonyHeiTi-Bold')
            .fontSize(20)
            .fontWeight(700)
            .textAlign(TextAlign.Center)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .maxLines(1)
            .margin({ left: 'auto', right: 'auto' })
            .flexGrow(1)

          Image(this.isClicked ? $r('app.media.ic_AI_read_on') : $r('app.media.ic_AI_read_normal'))
            .width(40)
            .height(40)
            .onClick(() => {
              this.isClicked = !this.isClicked;

              if (this.isClicked === true) {
                this.speaker.startSpeak(this.articleDetail!.brief)
              } else {
                this.speaker.stopSpeak();
              }
            })
        }
        .justifyContent(FlexAlign.Start)
        .alignItems(VerticalAlign.Center)
        .width(Const.FULL_SIZE)
        .height(56)
        .padding({ left: 16, right: 16 })

        WebComponent({ articleDetail: this.articleDetail })
      }
      .width(Const.FULL_SIZE)
      .height(Const.FULL_SIZE)
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .hideTitleBar(true)
  }
}