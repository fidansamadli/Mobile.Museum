import { AppColors } from '../common/Colors'
import { AppHeader } from '../components/Header'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct LoginPage {
  @State email: string = 'fi_danone@gmail.com'
  @State password: string = ''

  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
  }

  build() {
    Column() {
      AppHeader({
        title: 'Welcome',
        subtitle: 'Sign in to continue',
        showBack: true,
        onBack: () => Navigator.back()
      })

      Column() {
        Column() {
          Text('🏺')
            .fontSize(48)
        }
        .width(88)
        .height(88)
        .borderRadius(24)
        .backgroundColor(AppColors.Primary)
        .justifyContent(FlexAlign.Center)
        .margin({ bottom: 24 })

        Text('Global Museum Explorer')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.Text)
          .margin({ bottom: 8 })

        Text('Chinese Porcelain Collection')
          .fontSize(14)
          .fontColor(AppColors.Muted)
          .margin({ bottom: 32 })

        Text('Email')
          .fontSize(12)
          .fontColor(AppColors.Muted)
          .margin({ bottom: 6 })
        TextInput({ text: this.email, placeholder: 'Email address' })
          .width('100%')
          .height(48)
          .backgroundColor(AppColors.Background)
          .borderRadius(12)
          .padding({ left: 14, right: 14 })
          .onChange((value: string) => {
            this.email = value
          })

        Text('Password')
          .fontSize(12)
          .fontColor(AppColors.Muted)
          .margin({ top: 16, bottom: 6 })
        TextInput({ text: this.password, placeholder: 'Password' })
          .width('100%')
          .height(48)
          .backgroundColor(AppColors.Background)
          .borderRadius(12)
          .padding({ left: 14, right: 14 })
          .type(InputType.Password)
          .onChange((value: string) => {
            this.password = value
          })

        Button('Sign In')
          .width('100%')
          .height(48)
          .margin({ top: 28 })
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .backgroundColor(AppColors.Primary)
          .borderRadius(12)
          .onClick(() => Navigator.toIndex())

        Button('Continue as Guest')
          .width('100%')
          .height(48)
          .margin({ top: 12 })
          .fontSize(14)
          .fontColor(AppColors.Primary)
          .backgroundColor(Color.Transparent)
          .onClick(() => Navigator.toIndex())
      }
      .width('100%')
      .padding(24)
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(AppColors.Card)
  }
}
