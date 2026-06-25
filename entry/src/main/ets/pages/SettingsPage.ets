import { AppColors } from '../common/Colors'
import { AppHeader } from '../components/Header'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct SettingsPage {
  @State notificationsOn: boolean = true
  @State darkMode: boolean = false

  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
  }

  build() {
    Column() {
      AppHeader({
        title: 'Settings',
        subtitle: 'App preferences',
        showBack: true,
        onBack: () => Navigator.back()
      })

      Column({ space: 8 }) {
        this.SettingRow('🔔', 'Notifications', 'Exhibition alerts', this.notificationsOn, (v: boolean) => {
          this.notificationsOn = v
        })
        this.SettingRow('🌙', 'Dark Mode', 'Switch appearance', this.darkMode, (v: boolean) => {
          this.darkMode = v
        })

        Row() {
          Text('💾')
            .fontSize(18)
            .margin({ right: 14 })
          Column() {
            Text('Offline Storage')
              .fontSize(15)
              .fontColor(AppColors.Text)
            Text('0 MB used')
              .fontSize(12)
              .fontColor(AppColors.Muted)
              .margin({ top: 2 })
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
        }
        .width('100%')
        .padding(16)
        .backgroundColor(AppColors.Card)
        .borderRadius(12)
        .border({ width: 1, color: AppColors.Border })

        Row() {
          Text('🔒')
            .fontSize(18)
            .margin({ right: 14 })
          Column() {
            Text('Privacy')
              .fontSize(15)
              .fontColor(AppColors.Text)
            Text('Data stored locally only')
              .fontSize(12)
              .fontColor(AppColors.Muted)
              .margin({ top: 2 })
          }
          .alignItems(HorizontalAlign.Start)
        }
        .width('100%')
        .padding(16)
        .backgroundColor(AppColors.Card)
        .borderRadius(12)
        .border({ width: 1, color: AppColors.Border })
      }
      .padding(20)

      Blank()
    }
    .width('100%')
    .height('100%')
    .backgroundColor(AppColors.Background)
  }

  @Builder
  SettingRow(icon: string, title: string, subtitle: string, value: boolean, onChange: (v: boolean) => void) {
    Row() {
      Text(icon)
        .fontSize(18)
        .margin({ right: 14 })

      Column() {
        Text(title)
          .fontSize(15)
          .fontColor(AppColors.Text)
        Text(subtitle)
          .fontSize(12)
          .fontColor(AppColors.Muted)
          .margin({ top: 2 })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Toggle({ type: ToggleType.Switch, isOn: value })
        .onChange((isOn: boolean) => onChange(isOn))
    }
    .width('100%')
    .padding(16)
    .backgroundColor(AppColors.Card)
    .borderRadius(12)
    .border({ width: 1, color: AppColors.Border })
  }
}
