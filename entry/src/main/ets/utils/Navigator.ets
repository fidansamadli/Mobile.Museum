import { UIContext } from '@kit.ArkUI'
import common from '@ohos.app.ability.common'
import { PageRoutes } from '../common/Constants'

interface ReplaceUrlOptions {
  url: string
}

interface DetailRouteParams {
  id: number
}

interface PushUrlOptions {
  url: string
  params?: DetailRouteParams
}

interface RouterLike {
  pushUrl: (options: PushUrlOptions) => void
  replaceUrl: (options: ReplaceUrlOptions) => void
  back: () => void
  getParams: () => RouteParams
}

interface RouteParams {
  id?: number
}

export class Navigator {
  private static uiContext: UIContext | null = null

  static bindUIContext(uiContext: UIContext): void {
    Navigator.uiContext = uiContext
  }

  static getAbilityContext(): common.UIAbilityContext | null {
    if (Navigator.uiContext !== null) {
      return Navigator.uiContext.getHostContext() as common.UIAbilityContext
    }
    return null
  }

  private static getRouter(): RouterLike | null {
    if (Navigator.uiContext === null) {
      return null
    }
    return Navigator.uiContext.getRouter() as RouterLike
  }

  static toIndex(): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        const options: ReplaceUrlOptions = { url: PageRoutes.INDEX }
        routerObj.replaceUrl(options)
      } catch (err) {
        console.error(`Navigator.toIndex failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static toDetail(id: number): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        const params: DetailRouteParams = { id: id }
        const options: PushUrlOptions = { url: PageRoutes.DETAIL, params: params }
        routerObj.pushUrl(options)
      } catch (err) {
        console.error(`Navigator.toDetail failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static toLogin(): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        const options: PushUrlOptions = { url: PageRoutes.LOGIN }
        routerObj.pushUrl(options)
      } catch (err) {
        console.error(`Navigator.toLogin failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static toProfile(): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        const options: PushUrlOptions = { url: PageRoutes.PROFILE }
        routerObj.pushUrl(options)
      } catch (err) {
        console.error(`Navigator.toProfile failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static toSettings(): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        const options: PushUrlOptions = { url: PageRoutes.SETTINGS }
        routerObj.pushUrl(options)
      } catch (err) {
        console.error(`Navigator.toSettings failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static toAbout(): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        const options: PushUrlOptions = { url: PageRoutes.ABOUT }
        routerObj.pushUrl(options)
      } catch (err) {
        console.error(`Navigator.toAbout failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static toExplore(): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        const options: PushUrlOptions = { url: PageRoutes.EXPLORE }
        routerObj.pushUrl(options)
      } catch (err) {
        console.error(`Navigator.toExplore failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static back(): void {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        routerObj.back()
      } catch (err) {
        console.error(`Navigator.back failed: ${JSON.stringify(err)}`)
      }
    }
  }

  static getParams(): RouteParams {
    const routerObj = Navigator.getRouter()
    if (routerObj !== null) {
      try {
        return routerObj.getParams()
      } catch (err) {
        console.error(`Navigator.getParams failed: ${JSON.stringify(err)}`)
      }
    }
    const empty: RouteParams = {}
    return empty
  }
}
