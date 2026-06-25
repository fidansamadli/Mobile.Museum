import { preferences } from '@kit.ArkData'
import common from '@ohos.app.ability.common'
import { util } from '@kit.ArkTS'
import { FAVORITES_KEY, FAVORITES_STORE } from '../common/Constants'
import { Museum } from '../models/Museum'

export class MuseumService {
  private static instance: MuseumService | null = null
  private relics: Museum[] = []
  private favoriteIds: number[] = []
  private initialized: boolean = false
  private prefStore: preferences.Preferences | null = null

  static getInstance(): MuseumService {
    if (MuseumService.instance === null) {
      MuseumService.instance = new MuseumService()
    }
    return MuseumService.instance
  }

  async initialize(context: common.UIAbilityContext): Promise<void> {
    if (this.initialized) {
      return
    }
    await this.loadRelics(context)
    await this.loadFavorites(context)
    this.initialized = true
  }

  private async loadRelics(context: common.UIAbilityContext): Promise<void> {
    try {
      const rm = context.resourceManager
      const rawFile = await rm.getRawFileContent('museums.json')
      const decoder = util.TextDecoder.create('utf-8')
      const jsonStr = decoder.decodeToString(rawFile)
      this.relics = JSON.parse(jsonStr) as Museum[]
    } catch (err) {
      console.error(`MuseumService.loadRelics failed: ${JSON.stringify(err)}`)
      this.relics = []
    }
  }

  private async loadFavorites(context: common.UIAbilityContext): Promise<void> {
    try {
      this.prefStore = await preferences.getPreferences(context, FAVORITES_STORE)
      const stored = await this.prefStore.get(FAVORITES_KEY, '[]') as string
      this.favoriteIds = JSON.parse(stored) as number[]
    } catch (err) {
      console.error(`MuseumService.loadFavorites failed: ${JSON.stringify(err)}`)
      this.favoriteIds = []
    }
  }

  private async saveFavorites(): Promise<void> {
    if (this.prefStore !== null) {
      try {
        await this.prefStore.put(FAVORITES_KEY, JSON.stringify(this.favoriteIds))
        await this.prefStore.flush()
      } catch (err) {
        console.error(`MuseumService.saveFavorites failed: ${JSON.stringify(err)}`)
      }
    }
  }

  getAll(): Museum[] {
    return this.relics
  }

  getById(id: number): Museum | undefined {
    return this.relics.find((item: Museum) => item.id === id)
  }

  getFeatured(): Museum | undefined {
    if (this.relics.length === 0) {
      return undefined
    }
    return this.relics.reduce((best: Museum, item: Museum) =>
      item.popularity > best.popularity ? item : best, this.relics[0])
  }

  search(query: string): Museum[] {
    const q = query.trim().toLowerCase()
    if (q.length === 0) {
      return []
    }
    return this.relics.filter((item: Museum) =>
      item.name.toLowerCase().includes(q) ||
      item.dynasty.toLowerCase().includes(q) ||
      item.type.toLowerCase().includes(q) ||
      (item.museum !== undefined && item.museum.toLowerCase().includes(q)) ||
      item.description.toLowerCase().includes(q)
    )
  }

  filterByCategory(categoryId: string): Museum[] {
    if (categoryId === 'all') {
      return this.relics
    }
    return this.relics.filter((item: Museum) => item.category === categoryId)
  }

  filterByDynasty(dynastyId: string): Museum[] {
    if (dynastyId === 'all') {
      return this.relics
    }
    return this.relics.filter((item: Museum) => item.dynasty === dynastyId)
  }

  getFavorites(): Museum[] {
    return this.relics.filter((item: Museum) => this.favoriteIds.includes(item.id))
  }

  isFavorite(id: number): boolean {
    return this.favoriteIds.includes(id)
  }

  async toggleFavorite(id: number): Promise<boolean> {
    const index = this.favoriteIds.indexOf(id)
    if (index >= 0) {
      this.favoriteIds.splice(index, 1)
    } else {
      this.favoriteIds.push(id)
    }
    await this.saveFavorites()
    return this.favoriteIds.includes(id)
  }

  getFavoriteCount(): number {
    return this.favoriteIds.length
  }

  getPlaceholderEmoji(imageKey: string): string {
    const map: Record<string, string> = {
      'dragon': '🐉',
      'celadon': '🍵',
      'white_plate': '⚪',
      'phoenix': '🦚',
      'lotus': '🪷',
      'ruware': '🏺',
      'famille': '🌸',
      'monochrome': '⬜',
      'imperial': '👑',
      'underglaze': '🔵'
    }
    return map[imageKey] ?? '🏺'
  }

  getPlaceholderColor(imageKey: string): string {
    const map: Record<string, string> = {
      'dragon': '#1B4F8A',
      'celadon': '#7EB8A4',
      'white_plate': '#E8E4DC',
      'phoenix': '#C5A572',
      'lotus': '#5A9C6E',
      'ruware': '#6B7B8C',
      'famille': '#E8A0BF',
      'monochrome': '#B0B0B0',
      'imperial': '#8B4513',
      'underglaze': '#2E5A8C'
    }
    return map[imageKey] ?? '#7EB8A4'
  }
}
