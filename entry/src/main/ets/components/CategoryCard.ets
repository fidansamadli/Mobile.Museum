import { AppColors } from '../common/Colors'
import { CategoryItem } from '../common/Constants'

@Component
export struct CategoryCard {
  category: CategoryItem = { id: 'all', name: 'All', icon: '✦' }
  isActive: boolean = false
  onCategoryClick?: (id: string) => void

  build() {
    Column() {
      Text(this.category.icon)
        .fontSize(22)

      Text(this.category.name)
        .fontSize(11)
        .fontWeight(FontWeight.Medium)
        .fontColor(this.isActive ? Color.White : AppColors.Secondary)
        .margin({ top: 6 })
    }
    .width(80)
    .height(80)
    .borderRadius(16)
    .justifyContent(FlexAlign.Center)
    .backgroundColor(this.isActive ? AppColors.Primary : AppColors.Card)
    .border({ width: 1, color: this.isActive ? AppColors.Primary : AppColors.Border })
    .onClick(() => {
      if (this.onCategoryClick !== undefined) {
        this.onCategoryClick(this.category.id)
      }
    })
  }
}
