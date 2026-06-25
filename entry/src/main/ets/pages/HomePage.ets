import common from '@ohos.app.ability.common'
import { AppColors } from '../common/Colors'
import { CATEGORIES, CategoryItem } from '../common/Constants'
import { CategoryCard } from '../components/CategoryCard'
import { MuseumCard } from '../components/MuseumCard'
import { SearchBar } from '../components/SearchBar'
import { Museum } from '../models/Museum'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Component
export struct HomePage {
  @State relics: Museum[] = []
  @State featured: Museum | undefined = undefined
  @State activeCategory: string = 'all'
  @State searchText: string = ''
  @State favoriteIds: Set<number> = new Set()
  @Link refreshFavorites: number

  aboutToAppear(): void {
    this.loadData()
  }

  private async loadData(): Promise<void> {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext
    await MuseumService.getInstance().initialize(context)
    this.relics = MuseumService.getInstance().filterByCategory(this.activeCategory).slice(0, 4)
    this.featured = MuseumService.getInstance().getFeatured()
    this.syncFavorites()
  }

  private syncFavorites(): void {
    const ids = new Set<number>()
    MuseumService.getInstance().getFavorites().forEach((item: Museum) => {
      ids.add(item.id)
    })
    this.favoriteIds = ids
  }

  private async onCategoryChange(id: string): Promise<void> {
    this.activeCategory = id
    this.relics = MuseumService.getInstance().filterByCategory(id).slice(0, 4)
  }

  private async onToggleFavorite(id: number): Promise<void> {
    await MuseumService.getInstance().toggleFavorite(id)
    this.syncFavorites()
    this.refreshFavorites++
  }

  build() {
    Scroll() {
      Column() {
        Row() {
          Column() {
            Text('Good morning,')
              .fontSize(12)
              .fontColor(AppColors.Muted)
            Text('Fidan 👋')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor(AppColors.Text)
          }
          .alignItems(HorizontalAlign.Start)

          Blank()

          Button({ type: ButtonType.Normal }) {
            Text('👤')
              .fontSize(18)
          }
          .width(42)
          .height(42)
          .borderRadius(21)
          .backgroundColor(AppColors.Card)
          .border({ width: 1, color: AppColors.Border })
          .onClick(() => Navigator.toProfile())
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 16, bottom: 12 })

        Column() {
          SearchBar({
            placeholder: 'Search porcelain relics...',
            searchText: $searchText,
            onSearch: () => {
              if (this.searchText.trim().length > 0) {
                Navigator.toExplore()
              }
            }
          })
        }
        .padding({ left: 20, right: 20 })

        if (this.featured !== undefined) {
          Column() {
            Text('Featured Relic')
              .fontSize(13)
              .fontColor(AppColors.Muted)
              .margin({ bottom: 10 })

            Row() {
              Column() {
                Text(MuseumService.getInstance().getPlaceholderEmoji(this.featured!.image))
                  .fontSize(40)
              }
              .width(80)
              .height(80)
              .borderRadius(16)
              .backgroundColor(MuseumService.getInstance().getPlaceholderColor(this.featured!.image))
              .justifyContent(FlexAlign.Center)

              Column() {
                Text(this.featured!.name)
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(AppColors.Text)
                  .maxLines(2)

                Text(this.featured!.dynasty)
                  .fontSize(13)
                  .fontColor(AppColors.Primary)
                  .margin({ top: 4 })

                Text(`★ ${this.featured!.popularity}`)
                  .fontSize(12)
                  .fontColor(AppColors.Accent)
                  .margin({ top: 4 })
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)
              .margin({ left: 14 })
            }
            .width('100%')

            Button('View Details')
              .width('100%')
              .height(44)
              .margin({ top: 16 })
              .fontSize(14)
              .fontWeight(FontWeight.Bold)
              .backgroundColor(AppColors.Primary)
              .borderRadius(12)
              .onClick(() => Navigator.toDetail(this.featured!.id))
          }
          .width('100%')
          .padding(18)
          .margin({ left: 20, right: 20, top: 20 })
          .backgroundColor(AppColors.Card)
          .borderRadius(18)
          .border({ width: 1, color: AppColors.Border })
        }

        Text('Categories')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.Text)
          .margin({ left: 20, top: 24, bottom: 12 })

        Scroll() {
          Row({ space: 10 }) {
            ForEach(CATEGORIES, (cat: CategoryItem) => {
              CategoryCard({
                category: cat,
                isActive: this.activeCategory === cat.id,
                onCategoryClick: (id: string) => {
                  this.onCategoryChange(id)
                }
              })
            })
          }
          .padding({ left: 20, right: 20 })
        }
        .scrollable(ScrollDirection.Horizontal)
        .scrollBar(BarState.Off)

        Row() {
          Text('Popular Relics')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.Text)

          Blank()

          Text('See all →')
            .fontSize(13)
            .fontColor(AppColors.Primary)
            .onClick(() => Navigator.toExplore())
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 24, bottom: 12 })

        Column({ space: 12 }) {
          ForEach(this.relics, (item: Museum) => {
            MuseumCard({
              relic: item,
              isFavorite: this.favoriteIds.has(item.id),
              onItemClick: (id: number) => Navigator.toDetail(id),
              onFavoriteClick: (id: number) => {
                this.onToggleFavorite(id)
              }
            })
          })
        }
        .padding({ left: 20, right: 20, bottom: 24 })
      }
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Off)
    .backgroundColor(AppColors.Background)
  }
}
