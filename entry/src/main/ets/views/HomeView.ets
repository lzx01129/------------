import { BookshelfViewModel } from '../viewmodel/BookshelfViewModel';
import { BORDER, FOREST, INK, MUTED, PAGE_BG, SURFACE } from './Theme';

@Component
export struct HomeView {
  @ObjectLink vm: BookshelfViewModel;
  onOpenShelf: () => void = () => {
  };
  onOpenAdd: () => void = () => {
  };
  onOpenOnline: () => void = () => {
  };
  onOpenProfile: () => void = () => {
  };

  @Builder
  BookSpine(bookHeight: number, color: string, lineColor: string) {
    Column() {
      Row()
        .width('68%')
        .height(2)
        .backgroundColor(lineColor)
        .margin({ top: 13 })
      Row()
        .width('44%')
        .height(2)
        .backgroundColor(lineColor)
        .margin({ top: 5 })
    }
    .width(22)
    .height(bookHeight)
    .backgroundColor(color)
    .borderRadius({ topLeft: 6, topRight: 6 })
    .alignItems(HorizontalAlign.Center)
  }

  build() {
    Scroll() {
      Column() {
        // 品牌栏
        Row() {
          Row({ space: 10 }) {
            Text('墨')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFDF8')
              .width(38)
              .height(38)
              .textAlign(TextAlign.Center)
              .backgroundColor(FOREST)
              .borderRadius(12)
            Column({ space: 2 }) {
              Text('墨屿书架')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Text('INK ISLE · PRIVATE LIBRARY')
                .fontSize(8)
                .letterSpacing(1.3)
                .fontColor(MUTED)
            }
            .alignItems(HorizontalAlign.Start)
          }

          Blank()

          Row({ space: 6 }) {
            Text('●')
              .fontSize(7)
              .fontColor('#3D8B66')
            Text('本地存储')
              .fontSize(11)
              .fontColor('#245C46')
              .fontWeight(FontWeight.Medium)
          }
          .padding({ left: 10, right: 10, top: 6, bottom: 6 })
          .backgroundColor('#E6EFE8')
          .borderRadius(14)
        }
        .width('100%')
        .margin({ bottom: 22 })

        // 主视觉卡片
        Stack({ alignContent: Alignment.TopEnd }) {
          Column()
            .width(220)
            .height(220)
            .borderRadius(110)
            .backgroundColor('#12FFFFFF')
            .translate({ x: 82, y: -92 })

          Row() {
            Column() {
              Text('PRIVATE LIBRARY')
                .fontSize(9)
                .letterSpacing(2.2)
                .fontColor('#C7DBD1')
              Text('把读过的每一页，\n留在架上。')
                .fontSize(22)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FFFDF8')
                .lineHeight(33)
                .margin({ top: 12 })
              Blank()
              Row({ space: 16 }) {
                Column({ space: 2 }) {
                  Text(`${this.vm.totalCount}`)
                    .fontSize(23)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#FFFDF8')
                  Text('在架藏书')
                    .fontSize(11)
                    .fontColor('#BFD5C9')
                }
                .alignItems(HorizontalAlign.Start)

                Divider()
                  .vertical(true)
                  .height(30)
                  .color('#33FFFFFF')

                Column({ space: 2 }) {
                  Text(`${this.vm.readCount}`)
                    .fontSize(23)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#FFFDF8')
                  Text('已读数量')
                    .fontSize(11)
                    .fontColor('#BFD5C9')
                }
                .alignItems(HorizontalAlign.Start)

                Divider()
                  .vertical(true)
                  .height(30)
                  .color('#33FFFFFF')

                Column({ space: 2 }) {
                  Text(`${this.vm.unreadCount}`)
                    .fontSize(23)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#FFFDF8')
                  Text('待读')
                    .fontSize(11)
                    .fontColor('#BFD5C9')
                }
                .alignItems(HorizontalAlign.Start)
              }
            }
            .layoutWeight(1)
            .height('100%')
            .alignItems(HorizontalAlign.Start)

            // 装饰性书脊插画
            Column() {
              Row({ space: 5 }) {
                this.BookSpine(104, '#D8A45D', '#55FFFFFF')
                this.BookSpine(142, '#F3E5CD', '#26000000')
                this.BookSpine(122, '#C96748', '#40FFFFFF')
              }
              .alignItems(VerticalAlign.Bottom)
              .height(148)

              Row()
                .width(88)
                .height(6)
                .backgroundColor('#D8B47A')
                .borderRadius(3)
                .margin({ top: 4 })
            }
            .width(88)
            .justifyContent(FlexAlign.End)
          }
          .width('100%')
          .height('100%')
          .padding({ left: 24, right: 22, top: 26, bottom: 24 })
        }
        .width('100%')
        .height(292)
        .borderRadius(30)
        .linearGradient({ angle: 135, colors: [['#1D4035', 0.0], ['#2D5A4B', 1.0]] })
        .clip(true)
        .shadow({ radius: 22, color: '#2623483C', offsetX: 0, offsetY: 10 })
        .margin({ bottom: 26 })

        // 入口标题
        Row() {
          Column({ space: 3 }) {
            Text('到哪里逛逛')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor(INK)
            Text('四个入口，打理你的阅读日常')
              .fontSize(12)
              .fontColor(MUTED)
          }
          .alignItems(HorizontalAlign.Start)

          Blank()

          Text('01 / 04')
            .fontSize(11)
            .letterSpacing(1)
            .fontColor('#A29A8B')
        }
        .width('100%')
        .margin({ bottom: 14 })

        // 主入口：我的书架
        Row() {
          Column() {
            Text('架')
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor(FOREST)
          }
          .width(52)
          .height(62)
          .justifyContent(FlexAlign.Center)
          .backgroundColor('#E7F0E9')
          .borderRadius(16)
          .margin({ right: 16 })

          Column({ space: 5 }) {
            Row({ space: 8 }) {
              Text('我的书架')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              if (this.vm.totalCount > 0) {
                Text(`${this.vm.totalCount} 本`)
                  .fontSize(10)
                  .fontColor('#245C46')
                  .padding({ left: 7, right: 7, top: 2, bottom: 2 })
                  .backgroundColor('#E7F0E9')
                  .borderRadius(8)
              }
            }

            Text('查看全部藏书，按书名查询、更新阅读状态')
              .fontSize(12)
              .fontColor(MUTED)
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)

          Column() {
            Text('→')
              .fontSize(19)
              .fontColor('#FFFDF8')
          }
          .width(40)
          .height(40)
          .justifyContent(FlexAlign.Center)
          .backgroundColor(FOREST)
          .borderRadius(20)
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 16, bottom: 16 })
        .backgroundColor(SURFACE)
        .borderRadius(24)
        .border({ width: 1, color: BORDER })
        .shadow({ radius: 14, color: '#0F1F2A24', offsetX: 0, offsetY: 6 })
        .id('home_open_shelf')
        .onClick(() => {
          this.onOpenShelf();
        })
        .margin({ bottom: 12 })

        // 在线找书入口：HTTP GET 获取书目并加入本地书架
        Row() {
          Column() {
            Text('寻')
              .fontSize(21)
              .fontWeight(FontWeight.Bold)
              .fontColor('#8F4A25')
          }
          .width(52)
          .height(62)
          .justifyContent(FlexAlign.Center)
          .backgroundColor('#F8EBD9')
          .borderRadius(16)
          .margin({ right: 16 })

          Column({ space: 5 }) {
            Row({ space: 8 }) {
              Text('在线找书')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Text('HTTP')
                .fontSize(9)
                .letterSpacing(1.1)
                .fontWeight(FontWeight.Bold)
                .fontColor('#8A5A22')
                .padding({ left: 7, right: 7, top: 2, bottom: 2 })
                .backgroundColor('#F3E7D2')
                .borderRadius(8)
            }

            Text('按书名检索，一键加入本地书架')
              .fontSize(12)
              .fontColor('#8A6A52')
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)

          Column() {
            Text('→')
              .fontSize(19)
              .fontColor('#FFFDF8')
          }
          .width(40)
          .height(40)
          .justifyContent(FlexAlign.Center)
          .backgroundColor('#B87038')
          .borderRadius(20)
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 16, bottom: 16 })
        .backgroundColor('#F6EAD8')
        .borderRadius(24)
        .border({ width: 1, color: '#EADCC5' })
        .shadow({ radius: 14, color: '#0F1F2A24', offsetX: 0, offsetY: 6 })
        .id('home_open_online')
        .onClick(() => {
          this.onOpenOnline();
        })
        .margin({ bottom: 12 })

        // 次入口：上架新书 / 我的
        Row({ space: 12 }) {
          Column() {
            Row() {
              Text('＋')
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#8F4A25')
                .width(38)
                .height(38)
                .textAlign(TextAlign.Center)
                .backgroundColor('#F8EBD9')
                .borderRadius(12)
              Blank()
              Text('↗')
                .fontSize(16)
                .fontColor('#A16A42')
            }
            .width('100%')

            Blank()

            Text('上架新书')
              .fontSize(17)
              .fontWeight(FontWeight.Bold)
              .fontColor(INK)
              .margin({ bottom: 4 })
            Text('录入书名与作者\n新书默认未读')
              .fontSize(11)
              .fontColor('#8A6A52')
              .lineHeight(17)
              .width('100%')
          }
          .alignItems(HorizontalAlign.Start)
          .padding(16)
          .height(154)
          .layoutWeight(1)
          .backgroundColor('#F2E6D3')
          .borderRadius(24)
          .id('home_open_add')
          .onClick(() => {
            this.onOpenAdd();
          })

          Column() {
            Row() {
              Text('我')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor(FOREST)
                .width(38)
                .height(38)
                .textAlign(TextAlign.Center)
                .backgroundColor('#DCEAE1')
                .borderRadius(12)
              Blank()
              Text('↗')
                .fontSize(16)
                .fontColor('#59796C')
            }
            .width('100%')

            Blank()

            Row({ space: 8 }) {
              Text(`${this.vm.totalCount}`)
                .fontSize(26)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Text('本藏书')
                .fontSize(11)
                .fontColor('#5F786C')
                .margin({ bottom: 3 })
            }
            .alignItems(VerticalAlign.Bottom)
            .width('100%')

            Text('我的 · 阅读统计')
              .fontSize(11)
              .fontColor('#5F786C')
              .margin({ top: 4 })
              .width('100%')
          }
          .alignItems(HorizontalAlign.Start)
          .padding(16)
          .height(154)
          .layoutWeight(1)
          .backgroundColor('#E3EDE6')
          .borderRadius(24)
          .id('home_open_profile')
          .onClick(() => {
            this.onOpenProfile();
          })
        }
        .width('100%')
        .margin({ bottom: 22 })

        // 底部说明
        Row({ space: 8 }) {
          Row()
            .width(24)
            .height(1)
            .backgroundColor('#CFC6B6')
          Text('RELATIONALSTORE · 在线找书 · 离线可读 · 重启不丢失')
            .fontSize(9)
            .letterSpacing(0.8)
            .fontColor('#A29A8B')
          Row()
            .width(24)
            .height(1)
            .backgroundColor('#CFC6B6')
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 14, bottom: 30 })
      .alignItems(HorizontalAlign.Center)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
    .scrollBar(BarState.Off)
    .edgeEffect(EdgeEffect.Spring)
  }
}