import { AppColors } from '../common/Colors'
import { Museum } from '../models/Museum'
import { MuseumService } from '../services/MuseumService'

@Component
export struct MuseumCard {
  relic: Museum = {
    id: 0,
    name: '',
    dynasty: '',
    type: '',
    popularity: 0,
    description: '',
    image: ''
  }
  isFavorite: boolean = false
  onItemClick?: (id: number) => void
  onFavoriteClick?: (id: number) => void

  build() {
    Row() {
      Image($r(`app.media.${this.relic.image}`))
        .width(72)
        .height(72)
        .borderRadius(14)
        .objectFit(ImageFit.Cover)

      Column() {
        Text(this.relic.name)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.Text)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(this.relic.dynasty)
          .fontSize(12)
          .fontColor(AppColors.Primary)
          .margin({ top: 4 })

        Row() {
          Text(this.relic.type)
            .fontSize(11)
            .fontColor(AppColors.Muted)

          Blank()

          Row() {
            Text('★')
              .fontSize(11)
              .fontColor(AppColors.Accent)
            Text(`${this.relic.popularity}`)
              .fontSize(11)
              .fontColor(AppColors.Secondary)
              .margin({ left: 2 })
          }
        }
        .width('100%')
        .margin({ top: 6 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 14 })

      Text(this.isFavorite ? '❤️' : '🤍')
        .fontSize(20)
        .padding(8)
        .onClick(() => {
          if (this.onFavoriteClick !== undefined) {
            this.onFavoriteClick(this.relic.id)
          }
        })
    }
    .width('100%')
    .padding(14)
    .backgroundColor(AppColors.Card)
    .borderRadius(16)
    .border({ width: 1, color: AppColors.Border })
    .onClick(() => {
      if (this.onItemClick !== undefined) {
        this.onItemClick(this.relic.id)
      }
    })
  }
}
