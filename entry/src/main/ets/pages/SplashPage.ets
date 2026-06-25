import { AppColors } from '../common/Colors'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct SplashPage {
  @State progress: number = 0

  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
    const timer = setInterval(() => {
      if (this.progress < 100) {
        this.progress += 5
      }
    }, 90)

    setTimeout(() => {
      clearInterval(timer)
      Navigator.toIndex()
    }, 2500)
  }

  build() {
    Stack({ alignContent: Alignment.Center }) {
      Column()
        .width('100%')
        .height('100%')
        .linearGradient({
          angle: 160,
          colors: [[AppColors.SplashDark, 0], [AppColors.SplashMid, 0.5], ['#0A1535', 1]]
        })

      Column() {
        Column() {
          Text('🏺')
            .fontSize(48)
        }
        .width(96)
        .height(96)
        .borderRadius(28)
        .backgroundColor('rgba(255,255,255,0.12)')
        .border({ width: 1, color: 'rgba(255,255,255,0.2)' })
        .justifyContent(FlexAlign.Center)
        .margin({ bottom: 28 })

        Text('Chinese Porcelain Collection')
          .fontSize(11)
          .fontColor('rgba(255,255,255,0.5)')
          .letterSpacing(3)
          .margin({ bottom: 8 })

        Text('中国瓷器')
          .fontSize(32)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .margin({ bottom: 6 })

        Text('Global Museum Explorer')
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .fontColor('rgba(255,255,255,0.8)')
          .margin({ bottom: 12 })

        Text('Discover exquisite porcelain relics across world museums')
          .fontSize(12)
          .fontColor('rgba(255,255,255,0.4)')
          .textAlign(TextAlign.Center)
          .width('80%')
      }
      .alignItems(HorizontalAlign.Center)

      Column() {
        Row()
          .width(`${this.progress}%`)
          .height(3)
          .backgroundColor(AppColors.PrimaryLight)
          .borderRadius(2)

        Text('Preparing Your Journey')
          .fontSize(10)
          .fontColor('rgba(255,255,255,0.3)')
          .letterSpacing(2)
          .margin({ top: 12 })
      }
      .width('55%')
      .position({ x: '22.5%', y: '82%' })
    }
    .width('100%')
    .height('100%')
  }
}
