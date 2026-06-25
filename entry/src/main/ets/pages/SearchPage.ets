import common from '@ohos.app.ability.common'
import { AppColors } from '../common/Colors'
import { AppHeader } from '../components/Header'
import { MuseumCard } from '../components/MuseumCard'
import { SearchBar } from '../components/SearchBar'
import { Museum } from '../models/Museum'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Component
export struct SearchPage {
  @State searchText: string = ''
  @State results: Museum[] = []
  @State favoriteIds: Set<number> = new Set()
  @Link refreshFavorites: number

  aboutToAppear(): void {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext
    MuseumService.getInstance().initialize(context).then(() => {
      this.syncFavorites()
    })
  }

  private syncFavorites(): void {
    const ids = new Set<number>()
    MuseumService.getInstance().getFavorites().forEach((item: Museum) => {
      ids.add(item.id)
    })
    this.favoriteIds = ids
  }

  private onSearch(): void {
    this.results = MuseumService.getInstance().search(this.searchText)
  }

  private async onToggleFavorite(id: number): Promise<void> {
    await MuseumService.getInstance().toggleFavorite(id)
    this.syncFavorites()
    this.refreshFavorites++
  }

  build() {
    Column() {
      AppHeader({
        title: 'Search',
        subtitle: 'Find porcelain relics'
      })

      Column() {
        SearchBar({
          placeholder: 'Search by name, dynasty, museum...',
          searchText: $searchText,
          onSearch: () => this.onSearch()
        })
      }
      .padding({ left: 20, right: 20, bottom: 12 })

      if (this.searchText.trim().length === 0) {
        Column() {
          Text('🔍')
            .fontSize(48)
            .opacity(0.4)
          Text('Search our collection')
            .fontSize(15)
            .fontColor(AppColors.Muted)
            .margin({ top: 12 })
          Text('Try "Ming", "celadon", or "British Museum"')
            .fontSize(12)
            .fontColor(AppColors.Muted)
            .margin({ top: 6 })
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else if (this.results.length === 0) {
        Column() {
          Text('🏺')
            .fontSize(48)
            .opacity(0.4)
          Text('No results found')
            .fontSize(15)
            .fontColor(AppColors.Muted)
            .margin({ top: 12 })
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else {
        Scroll() {
          Column({ space: 12 }) {
            Text(`${this.results.length} result(s)`)
              .fontSize(13)
              .fontColor(AppColors.Muted)
              .margin({ bottom: 4 })

            ForEach(this.results, (item: Museum) => {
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
    }
    .width('100%')
    .height('100%')
    .backgroundColor(AppColors.Background)
  }
}
