export class PageRoutes {
  static readonly SPLASH: string = 'pages/SplashPage'
  static readonly INDEX: string = 'pages/Index'
  static readonly DETAIL: string = 'pages/MuseumDetailPage'
  static readonly LOGIN: string = 'pages/LoginPage'
  static readonly PROFILE: string = 'pages/ProfilePage'
  static readonly SETTINGS: string = 'pages/SettingsPage'
  static readonly ABOUT: string = 'pages/AboutPage'
  static readonly EXPLORE: string = 'pages/ExplorePage'
}

export class TabIndex {
  static readonly HOME: number = 0
  static readonly LIST: number = 1
  static readonly SEARCH: number = 2
  static readonly FAVORITES: number = 3
}

export interface CategoryItem {
  id: string
  name: string
  icon: string
}

export const CATEGORIES: CategoryItem[] = [
  { id: 'all', name: 'All', icon: '✦' },
  { id: 'blue-white', name: 'Blue & White', icon: '🔵' },
  { id: 'celadon', name: 'Celadon', icon: '🍵' },
  { id: 'imperial', name: 'Imperial', icon: '👑' },
  { id: 'monochrome', name: 'Monochrome', icon: '⚪' },
  { id: 'famille', name: 'Famille Rose', icon: '🌸' }
]

export const DYNASTIES: CategoryItem[] = [
  { id: 'all', name: 'All Dynasties', icon: '✦' },
  { id: 'Tang Dynasty', name: 'Tang', icon: '🏯' },
  { id: 'Song Dynasty', name: 'Song', icon: '🎋' },
  { id: 'Ming Dynasty', name: 'Ming', icon: '🐉' },
  { id: 'Qing Dynasty', name: 'Qing', icon: '👑' }
]

export const FAVORITES_STORE: string = 'favorites_store'
export const FAVORITES_KEY: string = 'favorite_ids'
