import { AppColors } from '../common/Colors'
import { TabIndex } from '../common/Constants'
import { BottomNavigation } from '../components/BottomNavigation'
import { FavoritesPage } from './FavoritesPage'
import { HomePage } from './HomePage'
import { MuseumListPage } from './MuseumListPage'
import { SearchPage } from './SearchPage'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct Index {
  @State currentTab: number = TabIndex.HOME
  @State refreshFavorites: number = 0

  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
    const context = Navigator.getAbilityContext()
    if (context !== null) {
      MuseumService.getInstance().initialize(context)
    }
  }

  build() {
    Column() {
      Column() {
        if (this.currentTab === TabIndex.HOME) {
          HomePage({ refreshFavorites: $refreshFavorites })
        } else if (this.currentTab === TabIndex.LIST) {
          MuseumListPage({ refreshFavorites: $refreshFavorites })
        } else if (this.currentTab === TabIndex.SEARCH) {
          SearchPage({ refreshFavorites: $refreshFavorites })
        } else if (this.currentTab === TabIndex.FAVORITES) {
          FavoritesPage({ refreshFavorites: $refreshFavorites })
        }
      }
      .layoutWeight(1)
      .width('100%')

      BottomNavigation({
        currentTab: this.currentTab,
        onTabChange: (index: number) => {
          this.currentTab = index
        }
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(AppColors.Background)
  }
}
