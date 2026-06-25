import common from '@ohos.app.ability.common'
import { AppColors } from '../common/Colors'
import { AppHeader } from '../components/Header'
import { MuseumCard } from '../components/MuseumCard'
import { SearchBar } from '../components/SearchBar'
import { Museum } from '../models/Museum'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Component
export struct MuseumListPage {
  @State relics: Museum[] = []
  @State searchText: string = ''
  @State favoriteIds: Set<number> = new Set()
  @Link refreshFavorites: number

  aboutToAppear(): void {
    this.loadData()
  }

  private async loadData(): Promise<void> {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext
    await MuseumService.getInstance().initialize(context)
    this.relics = MuseumService.getInstance().getAll()
    this.syncFavorites()
  }

  private syncFavorites(): void {
    const ids = new Set<number>()
    MuseumService.getInstance().getFavorites().forEach((item: Museum) => {
      ids.add(item.id)
    })
    this.favoriteIds = ids
  }

  private getFilteredRelics(): Museum[] {
    const q = this.searchText.trim().toLowerCase()
    if (q.length === 0) {
      return this.relics
    }
    return this.relics.filter((item: Museum) =>
      item.name.toLowerCase().includes(q) ||
      item.dynasty.toLowerCase().includes(q)
    )
  }

  private async onToggleFavorite(id: number): Promise<void> {
    await MuseumService.getInstance().toggleFavorite(id)
    this.syncFavorites()
    this.refreshFavorites++
  }

  build() {
    Column() {
      AppHeader({
        title: 'Porcelain Relics',
        subtitle: `${this.relics.length} masterpieces`
      })

      Column() {
        SearchBar({
          placeholder: 'Filter relics...',
          searchText: $searchText
        })
      }
      .padding({ left: 20, right: 20, bottom: 12 })

      Scroll() {
        Column({ space: 12 }) {
          ForEach(this.getFilteredRelics(), (item: Museum) => {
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
