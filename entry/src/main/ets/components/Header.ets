import { AppColors } from '../common/Colors'

@Component
export struct AppHeader {
  title: string = ''
  subtitle: string = ''
  showBack: boolean = false
  onBack?: () => void

  build() {
    Row() {
      if (this.showBack) {
        Button({ type: ButtonType.Normal }) {
          Text('←')
            .fontSize(20)
            .fontColor(AppColors.Text)
        }
        .width(40)
        .height(40)
        .backgroundColor(AppColors.Card)
        .borderRadius(12)
        .onClick(() => {
          if (this.onBack !== undefined) {
            this.onBack()
          }
        })
      }

      Column() {
        Text(this.title)
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.Text)

        if (this.subtitle.length > 0) {
          Text(this.subtitle)
            .fontSize(13)
            .fontColor(AppColors.Muted)
            .margin({ top: 2 })
        }
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: this.showBack ? 12 : 0 })
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 12, bottom: 8 })
  }
}
