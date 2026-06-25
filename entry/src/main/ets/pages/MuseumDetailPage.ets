import common from '@ohos.app.ability.common'
import { AppColors } from '../common/Colors'
import { Museum } from '../models/Museum'
import { MuseumService } from '../services/MuseumService'
import { Navigator } from '../utils/Navigator'

@Entry
@Component
struct MuseumDetailPage {
  @State relic: Museum | undefined = undefined
  @State isFavorite: boolean = false
  private relicId: number = 0

  aboutToAppear(): void {
    Navigator.bindUIContext(this.getUIContext())
    const params = Navigator.getParams()
    if (params.id !== undefined) {
      this.relicId = params.id
    }
    this.loadRelic()
  }

  private async loadRelic(): Promise<void> {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext
    await MuseumService.getInstance().initialize(context)
    this.relic = MuseumService.getInstance().getById(this.relicId)
    if (this.relic !== undefined) {
      this.isFavorite = MuseumService.getInstance().isFavorite(this.relic.id)
    }
  }

  private async toggleFavorite(): Promise<void> {
    if (this.relic !== undefined) {
      this.isFavorite = await MuseumService.getInstance().toggleFavorite(this.relic.id)
    }
  }
  
  private getImageResource(): Resource {
  switch (this.relic?.image) {
    case 'dragon':
      return $r('app.media.dragon')

    case 'celadon':
      return $r('app.media.celadon')

    case 'white_plate':
      return $r('app.media.white_plate')

    case 'phoenix':
      return $r('app.media.phoenix')

    case 'lotus':
      return $r('app.media.lotus')

    case 'ruware':
      return $r('app.media.ruware')

    case 'famille':
      return $r('app.media.famille')

    case 'monochrome':
      return $r('app.media.monochrome')

    case 'imperial':
      return $r('app.media.imperial')

    case 'underglaze':
      return $r('app.media.underglaze')

    default:
      return $r('app.media.dragon')
  }
}

  build() {
    Column() {
      if (this.relic === undefined) {
        Column() {
          Text('Relic not found')
            .fontColor(AppColors.Muted)
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else {
     Scroll() {
       Column() {

         Stack({ alignContent: Alignment.TopStart }) {

           Image(this.getImageResource())
             .width('100%')
             .height(260)
             .objectFit(ImageFit.Cover)

           Row() {
             Button({ type: ButtonType.Normal }) {
               Text('←')
                 .fontSize(20)
                 .fontColor(Color.White)
             }
             .width(40)
             .height(40)
             .backgroundColor('rgba(0,0,0,0.3)')
             .borderRadius(12)
             .onClick(() => Navigator.back())

             Blank()

             Button({ type: ButtonType.Normal }) {
               Text(this.isFavorite ? '❤️' : '🤍')
                 .fontSize(20)
             }
             .width(40)
             .height(40)
             .backgroundColor('rgba(0,0,0,0.3)')
             .borderRadius(12)
             .onClick(() => this.toggleFavorite())
           }
           .width('100%')
           .padding(16)
         }

  
    

          Column() {
              Text(this.relic!.name)
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .fontColor(AppColors.Text)

              Row() {
                Text(this.relic!.dynasty)
                  .fontSize(14)
                  .fontColor(AppColors.Primary)
                  .fontWeight(FontWeight.Medium)

                Text(' · ')
                  .fontColor(AppColors.Muted)

                Text(`★ ${this.relic!.popularity}`)
                  .fontSize(14)
                  .fontColor(AppColors.Accent)
              }
              .margin({ top: 8 })

              if (this.relic!.period !== undefined) {
                Row() {
                  Text('📅')
                    .fontSize(14)
                  Text(this.relic!.period!)
                    .fontSize(13)
                    .fontColor(AppColors.Secondary)
                    .margin({ left: 6 })
                }
                .margin({ top: 12 })
              }

              if (this.relic!.museum !== undefined) {
                Row() {
                  Text('🏛️')
                    .fontSize(14)
                  Text(this.relic!.museum!)
                    .fontSize(13)
                    .fontColor(AppColors.Secondary)
                    .margin({ left: 6 })
                }
                .margin({ top: 8 })
              }

              Row() {
                Text(this.relic!.type)
                  .fontSize(11)
                  .fontColor(AppColors.Muted)
                  .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                  .backgroundColor(AppColors.Background)
                  .borderRadius(8)

                if (this.relic!.category !== undefined) {
                  Text(this.relic!.category!)
                    .fontSize(11)
                    .fontColor(AppColors.Primary)
                    .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                    .backgroundColor('#E8F0FA')
                    .borderRadius(8)
                    .margin({ left: 8 })
                }
              }
              .margin({ top: 16 })

              Text('Description')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor(AppColors.Text)
                .margin({ top: 24, bottom: 8 })

              Text(this.relic!.description)
                .fontSize(14)
                .fontColor(AppColors.Secondary)
                .lineHeight(22)
            }
            .width('100%')
            .padding(20)
            .alignItems(HorizontalAlign.Start)
          }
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
