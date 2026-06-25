import common from '@ohos.app.ability.common'
import { AppColors } from '../common/Colors'
import { AppHeader } from '../components/Header'
import { MuseumCard } from '../components/MuseumCard'
import { Museum } from '../models/Museum'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Component
export struct FavoritesPage {
  @State favorites: Museum[] = []
  @Link refreshFavorites: number

  aboutToAppear(): void {
    this.loadFavorites()
  }

  private async loadFavorites(): Promise<void> {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext
    await MuseumService.getInstance().initialize(context)
    this.favorites = MuseumService.getInstance().getFavorites()
  }

  private async onToggleFavorite(id: number): Promise<void> {
    await MuseumService.getInstance().toggleFavorite(id)
    this.favorites = MuseumService.getInstance().getFavorites()
    this.refreshFavorites++
  }

  build() {
    Column() {
      AppHeader({
        title: 'Saved Relics',
        subtitle: `${this.favorites.length} items saved`
      })

      if (this.favorites.length === 0) {
        Column() {
          Text('❤️')
            .fontSize(48)
            .opacity(0.4)
          Text('No saved relics yet')
            .fontSize(15)
            .fontColor(AppColors.Muted)
            .margin({ top: 12 })
          Text('Tap the heart on any relic to save it')
            .fontSize(12)
            .fontColor(AppColors.Muted)
            .margin({ top: 6 })

          Button('Explore Collection')
            .margin({ top: 20 })
            .backgroundColor(AppColors.Primary)
            .borderRadius(12)
            .onClick(() => Navigator.toExplore())
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else {
        Scroll() {
          Column({ space: 12 }) {
            ForEach(this.favorites, (item: Museum) => {
              MuseumCard({
                relic: item,
                isFavorite: true,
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
