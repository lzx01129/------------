import { BookshelfViewModel } from '../viewmodel/BookshelfViewModel';
import { BORDER, FOREST, INK, MUTED, PAGE_BG, SURFACE } from './Theme';

@Component
export struct ProfilePage {
  @ObjectLink vm: BookshelfViewModel;
  onBack: () => void = () => {
  };

  build() {
    NavDestination() {
      Scroll() {
        Column() {
          // 顶部栏
          Row() {
            Text('←')
              .fontSize(19)
              .fontColor(INK)
              .width(42)
              .height(42)
              .textAlign(TextAlign.Center)
              .backgroundColor(SURFACE)
              .borderRadius(21)
              .border({ width: 1, color: BORDER })
              .id('profile_back')
              .onClick(() => {
                this.onBack();
              })

            Column({ space: 2 }) {
              Text('我的')
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Text('看看你的阅读足迹')
                .fontSize(12)
                .fontColor(MUTED)
            }
            .alignItems(HorizontalAlign.Start)
            .margin({ left: 12 })

            Blank()

            Text('PROFILE')
              .fontSize(9)
              .letterSpacing(1.4)
              .fontColor('#8A8275')
              .padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .backgroundColor('#EFE8DB')
              .borderRadius(12)
          }
          .width('100%')
          .margin({ top: 8, bottom: 18 })

          // 个人信息卡
          Stack({ alignContent: Alignment.TopEnd }) {
            Column()
              .width(170)
              .height(170)
              .borderRadius(85)
              .backgroundColor('#10FFFFFF')
              .translate({ x: 58, y: -70 })

            Row() {
              Stack({ alignContent: Alignment.Center }) {
                Row()
                  .width(64)
                  .height(64)
                  .borderRadius(32)
                  .backgroundColor('#F4E5CC')
                Text('墨')
                  .fontSize(26)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(FOREST)
              }
              .margin({ right: 14 })

              Column({ space: 4 }) {
                Text('书页旅人')
                  .fontSize(22)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FFFDF8')
                  .id('profile_nickname')
                Text('在字里行间，慢慢生活。')
                  .fontSize(12)
                  .fontColor('#C3D8CD')
                Row({ space: 6 }) {
                  Text('●')
                    .fontSize(7)
                    .fontColor('#E8B575')
                  Text('个人私藏书房')
                    .fontSize(10)
                    .fontColor('#EAD7B8')
                }
                .margin({ top: 4 })
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)
            }
            .width('100%')
            .padding({ left: 20, right: 20, top: 22, bottom: 22 })
          }
          .width('100%')
          .borderRadius(26)
          .linearGradient({ angle: 135, colors: [['#1D4035', 0.0], ['#315F50', 1.0]] })
          .clip(true)
          .shadow({ radius: 18, color: '#2223483C', offsetX: 0, offsetY: 8 })
          .margin({ bottom: 14 })

          // 两项核心统计
          Row({ space: 12 }) {
            Column() {
              Row() {
                Text('藏')
                  .fontSize(13)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(FOREST)
                  .width(32)
                  .height(32)
                  .textAlign(TextAlign.Center)
                  .backgroundColor('#E7F0E9')
                  .borderRadius(10)
                Blank()
                Text('TOTAL')
                  .fontSize(9)
                  .letterSpacing(1)
                  .fontColor('#A29A8B')
              }
              .width('100%')

              Blank()

              Row({ space: 5 }) {
                Text(`${this.vm.totalCount}`)
                  .fontSize(38)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(INK)
                  .id('stat_total')
                Text('本')
                  .fontSize(12)
                  .fontColor(MUTED)
                  .margin({ bottom: 7 })
              }
              .alignItems(VerticalAlign.Bottom)
              .width('100%')

              Text('藏书总数')
                .fontSize(12)
                .fontColor(MUTED)
                .width('100%')
                .margin({ top: 2 })
            }
            .alignItems(HorizontalAlign.Start)
            .height(142)
            .layoutWeight(1)
            .padding(16)
            .backgroundColor(SURFACE)
            .borderRadius(24)
            .border({ width: 1, color: BORDER })

            Column() {
              Row() {
                Text('读')
                  .fontSize(13)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FFFDF8')
                  .width(32)
                  .height(32)
                  .textAlign(TextAlign.Center)
                  .backgroundColor('#3B6C5B')
                  .borderRadius(10)
                Blank()
                Text('READ')
                  .fontSize(9)
                  .letterSpacing(1)
                  .fontColor('#BFD5C9')
              }
              .width('100%')

              Blank()

              Row({ space: 5 }) {
                Text(`${this.vm.readCount}`)
                  .fontSize(38)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FFFDF8')
                  .id('stat_read')
                Text('本')
                  .fontSize(12)
                  .fontColor('#BFD5C9')
                  .margin({ bottom: 7 })
              }
              .alignItems(VerticalAlign.Bottom)
              .width('100%')

              Text('已读数量')
                .fontSize(12)
                .fontColor('#BFD5C9')
                .width('100%')
                .margin({ top: 2 })
            }
            .alignItems(HorizontalAlign.Start)
            .height(142)
            .layoutWeight(1)
            .padding(16)
            .backgroundColor(FOREST)
            .borderRadius(24)
          }
          .width('100%')
          .margin({ bottom: 12 })

          // 阅读进度
          Column() {
            Row() {
              Column({ space: 3 }) {
                Text('阅读完成度')
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(INK)
                Text(this.vm.totalCount === 0 ? '上架第一本书后，这里会记录你的进度' : '读完一本，就向前一步')
                  .fontSize(11)
                  .fontColor(MUTED)
              }
              .alignItems(HorizontalAlign.Start)

              Blank()

              Text(`${this.vm.readPercent}%`)
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .fontColor('#B26A2C')
            }
            .width('100%')

            Stack({ alignContent: Alignment.Start }) {
              Row()
                .width('100%')
                .height(10)
                .backgroundColor('#EDE5D8')
                .borderRadius(5)
              Row()
                .width(`${this.vm.readPercent}%`)
                .height(10)
                .backgroundColor('#D08A42')
                .borderRadius(5)
            }
            .width('100%')
            .height(10)
            .margin({ top: 16, bottom: 12 })

            Row() {
              Row({ space: 6 }) {
                Row()
                  .width(7)
                  .height(7)
                  .borderRadius(4)
                  .backgroundColor('#D08A42')
                Text(`已读 ${this.vm.readCount} 本`)
                  .fontSize(11)
                  .fontColor('#6E675C')
              }

              Blank()

              Row({ space: 6 }) {
                Row()
                  .width(7)
                  .height(7)
                  .borderRadius(4)
                  .backgroundColor('#CFC5B5')
                Text(`未读 ${this.vm.unreadCount} 本`)
                  .fontSize(11)
                  .fontColor('#6E675C')
              }
            }
            .width('100%')
          }
          .width('100%')
          .padding({ left: 18, right: 18, top: 16, bottom: 16 })
          .backgroundColor(SURFACE)
          .borderRadius(24)
          .border({ width: 1, color: BORDER })
          .margin({ bottom: 12 })

          // 本地数据说明
          Row() {
            Text('库')
              .fontSize(14)
              .fontWeight(FontWeight.Bold)
              .fontColor(FOREST)
              .width(38)
              .height(38)
              .textAlign(TextAlign.Center)
              .backgroundColor('#E7F0E9')
              .borderRadius(12)
              .margin({ right: 12 })

            Column({ space: 3 }) {
              Text('本地数据已启用')
                .fontSize(13)
                .fontWeight(FontWeight.Medium)
                .fontColor(INK)
              Text('图书、编号、在线书目 id 与阅读状态保存在本机 Bookshelf.db，关闭应用再打开仍会保留。')
                .fontSize(11)
                .fontColor(MUTED)
                .lineHeight(17)
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)
          }
          .width('100%')
          .padding({ left: 14, right: 14, top: 14, bottom: 14 })
          .backgroundColor('#EFE9DC')
          .borderRadius(20)

          Text('墨屿书架  ·  RELATIONALSTORE')
            .fontSize(9)
            .letterSpacing(1.3)
            .fontColor('#A29A8B')
            .margin({ top: 20 })
        }
        .width('100%')
        .padding({ left: 20, right: 20, bottom: 28 })
        .alignItems(HorizontalAlign.Center)
      }
      .width('100%')
      .height('100%')
      .backgroundColor(PAGE_BG)
      .scrollBar(BarState.Off)
      .edgeEffect(EdgeEffect.Spring)
    }
    .hideTitleBar(true)
    .backgroundColor(PAGE_BG)
  }
}