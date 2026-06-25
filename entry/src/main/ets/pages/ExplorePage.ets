import common from '@ohos.app.ability.common'
import { AppColors } from '../common/Colors'
import { DYNASTIES, CategoryItem } from '../common/Constants'
import { CategoryCard } from '../components/CategoryCard'
import { AppHeader } from '../components/Header'
import { MuseumCard } from '../components/MuseumCard'
import { Museum } from '../models/Museum'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct ExplorePage {
  @State activeDynasty: string = 'all'
  @State relics: Museum[] = []
  @State favoriteIds: Set<number> = new Set()

  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
    this.loadData()
  }

  private async loadData(): Promise<void> {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext
    await MuseumService.getInstance().initialize(context)
    this.relics = MuseumService.getInstance().filterByDynasty(this.activeDynasty)
    this.syncFavorites()
  }

  private syncFavorites(): void {
    const ids = new Set<number>()
    MuseumService.getInstance().getFavorites().forEach((item: Museum) => {
      ids.add(item.id)
    })
    this.favoriteIds = ids
  }

  private async onDynastyChange(id: string): Promise<void> {
    this.activeDynasty = id
    this.relics = MuseumService.getInstance().filterByDynasty(id)
  }

  private async onToggleFavorite(id: number): Promise<void> {
    await MuseumService.getInstance().toggleFavorite(id)
    this.syncFavorites()
  }

  build() {
    Column() {
      AppHeader({
        title: 'Explore',
        subtitle: 'Browse by dynasty',
        showBack: true,
        onBack: () => Navigator.back()
      })

      Scroll() {
        Row({ space: 10 }) {
          ForEach(DYNASTIES, (dyn: CategoryItem) => {
            CategoryCard({
              category: dyn,
              isActive: this.activeDynasty === dyn.id,
              onCategoryClick: (id: string) => {
                this.onDynastyChange(id)
              }
            })
          })
        }
        .padding({ left: 20, right: 20, bottom: 16 })
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)
      .height(100)

      Scroll() {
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
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(AppColors.Background)
  }
}
