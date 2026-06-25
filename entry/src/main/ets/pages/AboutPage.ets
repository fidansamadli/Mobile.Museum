import { AppColors } from '../common/Colors'
import { AppHeader } from '../components/Header'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct AboutPage {
  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
  }

  build() {
    Column() {
      AppHeader({
        title: 'About',
        showBack: true,
        onBack: () => Navigator.back()
      })

      Scroll() {
        Column() {
          Column() {
            Text('🏺')
              .fontSize(48)
          }
          .width(96)
          .height(96)
          .borderRadius(28)
          .backgroundColor(AppColors.Primary)
          .justifyContent(FlexAlign.Center)
          .margin({ bottom: 20 })

          Text('Global Museum Explorer')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.Text)

          Text('Version 1.0.0')
            .fontSize(13)
            .fontColor(AppColors.Muted)
            .margin({ top: 4, bottom: 24 })

          Text('Chinese Porcelain Collection')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.Text)
            .margin({ bottom: 8 })

          Text('Explore exquisite Chinese porcelain relics housed in museums around the world. This app uses local data only — no cloud, no backend required.')
            .fontSize(14)
            .fontColor(AppColors.Secondary)
            .lineHeight(22)
            .textAlign(TextAlign.Center)

          Column() {
            Text('Features')
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .fontColor(AppColors.Text)
              .margin({ bottom: 12 })

            this.FeatureItem('🏺', 'Browse porcelain masterpieces')
            this.FeatureItem('🔍', 'Search by dynasty and museum')
            this.FeatureItem('❤️', 'Save favorite relics locally')
            this.FeatureItem('🧭', 'Explore by dynasty')
          }
          .width('100%')
          .padding(18)
          .margin({ top: 28 })
          .backgroundColor(AppColors.Card)
          .borderRadius(16)
          .border({ width: 1, color: AppColors.Border })
          .alignItems(HorizontalAlign.Start)
        }
        .width('100%')
        .padding(24)
        .alignItems(HorizontalAlign.Center)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(AppColors.Background)
  }

  @Builder
  FeatureItem(icon: string, text: string) {
    Row() {
      Text(icon)
        .fontSize(16)
        .margin({ right: 10 })
      Text(text)
        .fontSize(14)
        .fontColor(AppColors.Secondary)
    }
    .margin({ bottom: 10 })
  }
}
