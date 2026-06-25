import common from '@ohos.app.ability.common'
import { AppColors } from '../common/Colors'
import { AppHeader } from '../components/Header'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct ProfilePage {
  @State favoriteCount: number = 0
  @State relicCount: number = 0

  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext
    MuseumService.getInstance().initialize(context).then(() => {
      this.favoriteCount = MuseumService.getInstance().getFavoriteCount()
      this.relicCount = MuseumService.getInstance().getAll().length
    })
  }

  build() {
    Column() {
      AppHeader({
        title: 'Profile',
        showBack: true,
        onBack: () => Navigator.back()
      })

      Scroll() {
        Column() {
          Column() {
            Column() {
              Text('🏺')
                .fontSize(36)
            }
            .width(88)
            .height(88)
            .borderRadius(44)
            .backgroundColor(AppColors.Primary)
            .justifyContent(FlexAlign.Center)
            .margin({ bottom: 12 })

            Text('Fidan')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor(AppColors.Text)

            Text('fi_danone@gmail.com')
              .fontSize(13)
              .fontColor(AppColors.Muted)
              .margin({ top: 4, bottom: 24 })

            Row() {
              this.StatCard('🏺', `${this.relicCount}`, 'Relics')
              this.StatCard('❤️', `${this.favoriteCount}`, 'Saved')
              this.StatCard('🏛️', '5', 'Museums')
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)
          }
          .width('100%')
          .padding({ top: 16, bottom: 24 })
          .alignItems(HorizontalAlign.Center)

          Column({ space: 2 }) {
            this.MenuRow('🧭', 'Explore Collection', () => Navigator.toExplore())
            this.MenuRow('⚙️', 'Settings', () => Navigator.toSettings())
            this.MenuRow('ℹ️', 'About', () => Navigator.toAbout())
            this.MenuRow('🚪', 'Sign Out', () => Navigator.toLogin())
          }
          .padding({ left: 20, right: 20, bottom: 24 })
        }
        .width('100%')
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(AppColors.Background)
  }

  @Builder
  StatCard(icon: string, value: string, label: string) {
    Column() {
      Text(icon)
        .fontSize(18)
      Text(value)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(AppColors.Text)
        .margin({ top: 4 })
      Text(label)
        .fontSize(10)
        .fontColor(AppColors.Muted)
        .margin({ top: 2 })
    }
    .width('30%')
    .padding(12)
    .backgroundColor(AppColors.Card)
    .borderRadius(14)
    .border({ width: 1, color: AppColors.Border })
  }

  @Builder
  MenuRow(icon: string, label: string, onPress: () => void) {
    Row() {
      Text(icon)
        .fontSize(18)
        .margin({ right: 14 })

      Text(label)
        .fontSize(15)
        .fontColor(AppColors.Text)
        .layoutWeight(1)

      Text('›')
        .fontSize(18)
        .fontColor(AppColors.Muted)
    }
    .width('100%')
    .height(52)
    .padding({ left: 16, right: 16 })
    .backgroundColor(AppColors.Card)
    .borderRadius(12)
    .margin({ bottom: 8 })
    .onClick(onPress)
  }
}
