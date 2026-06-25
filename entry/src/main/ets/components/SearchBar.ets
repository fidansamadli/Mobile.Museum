import { AppColors } from '../common/Colors'

@Component
export struct SearchBar {
  placeholder: string = 'Search...'
  @Link searchText: string
  onSearch?: () => void

  build() {
    Row() {
      Text('🔍')
        .fontSize(16)
        .margin({ right: 10 })

      TextInput({ text: this.searchText, placeholder: this.placeholder })
        .layoutWeight(1)
        .height(44)
        .backgroundColor(Color.Transparent)
        .fontSize(15)
        .fontColor(AppColors.Text)
        .placeholderColor(AppColors.Muted)
        .onChange((value: string) => {
          this.searchText = value
        })
        .onSubmit(() => {
          if (this.onSearch !== undefined) {
            this.onSearch()
          }
        })

      if (this.searchText.length > 0) {
        Text('✕')
          .fontSize(14)
          .fontColor(AppColors.Muted)
          .padding(8)
          .onClick(() => {
            this.searchText = ''
          })
      }
    }
    .width('100%')
    .height(50)
    .padding({ left: 16, right: 12 })
    .backgroundColor(AppColors.Card)
    .borderRadius(14)
    .border({ width: 1, color: AppColors.Border })
  }
}
