import { AppColors } from '../common/Colors'
import { TabIndex } from '../common/Constants'

@Component
export struct BottomNavigation {
  currentTab: number = 0
  onTabChange?: (index: number) => void

  build() {
    Row() {
      this.TabItem(TabIndex.HOME, '🏠', 'Home')
      this.TabItem(TabIndex.LIST, '🏺', 'Relics')
      this.TabItem(TabIndex.SEARCH, '🔍', 'Search')
      this.TabItem(TabIndex.FAVORITES, '❤️', 'Saved')
    }
    .width('100%')
    .height(72)
    .padding({ top: 8, bottom: 12 })
    .backgroundColor(AppColors.Card)
    .border({ width: { top: 1 }, color: AppColors.Border })
    .justifyContent(FlexAlign.SpaceAround)
  }

  @Builder
  TabItem(index: number, icon: string, label: string) {
    Column() {
      Text(icon)
        .fontSize(this.currentTab === index ? 26 : 24)
        .opacity(this.currentTab === index ? 1 : 0.6)

      Text(label)
        .fontSize(10)
        .fontWeight(this.currentTab === index ? FontWeight.Bold : FontWeight.Normal)
        .fontColor(this.currentTab === index ? AppColors.Primary : AppColors.Muted)
        .margin({ top: 4 })
    }
    .width('25%')
    .onClick(() => {
      if (this.onTabChange !== undefined) {
        this.onTabChange(index)
      }
    })
  }
}
