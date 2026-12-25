import { promptAction } from '@kit.ArkUI';
import { OnlineBook, OnlineAddResult } from '../model/OnlineBook';
import { BookshelfViewModel } from '../viewmodel/BookshelfViewModel';
import {
  BORDER,
  FOREST,
  FOREST_LIGHT,
  INK,
  MUTED,
  PAGE_BG,
  SURFACE,
  TERRACOTTA
} from './Theme';

@Component
export struct OnlineSearchPage {
  @ObjectLink vm: BookshelfViewModel;
  onBack: () => void = () => {
  };
  onOpenShelf: () => void = () => {
  };

  private startSearch(): void {
    if (this.vm.onlineLoading) {
      return;
    }
    this.vm.searchOnline();
  }

  private retrySearch(): void {
    if (this.vm.onlineLoading) {
      return;
    }
    this.vm.retryOnline();
  }

  private addBook(book: OnlineBook): void {
    this.vm.addOnlineBook(book).then((result: OnlineAddResult) => {
      promptAction.showToast({
        message: result.message,
        duration: 2400
      });
    });
  }

  private keywordLabel(): string {
    return this.vm.lastOnlineKeyword.length > 0 ? `“${this.vm.lastOnlineKeyword}”` : '全部书目';
  }

  @Builder
  LoadingPanel() {
    Column() {
      LoadingProgress()
        .width(38)
        .height(38)
        .color(FOREST)
        .margin({ bottom: 14 })
      Text('正在请求书目…')
        .fontSize(15)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
        .margin({ bottom: 8 })
      Text(`GET ${this.vm.onlineApiUrl}`)
        .fontSize(11)
        .fontColor(MUTED)
        .textAlign(TextAlign.Center)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 28, bottom: 28 })
    .backgroundColor(SURFACE)
    .borderRadius(24)
    .border({ width: 1, color: BORDER })
    .id('online_loading')
  }

  @Builder
  ErrorPanel() {
    Column() {
      Stack({ alignContent: Alignment.Center }) {
        Row()
          .width(58)
          .height(58)
          .borderRadius(29)
          .backgroundColor('#F7DED5')
        Text('!')
          .fontSize(27)
          .fontWeight(FontWeight.Bold)
          .fontColor(TERRACOTTA)
      }
      .margin({ bottom: 14 })

      Text('请求失败')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
        .margin({ bottom: 8 })

      Text(this.vm.onlineError)
        .fontSize(13)
        .fontColor('#8B4532')
        .lineHeight(20)
        .textAlign(TextAlign.Center)
        .width('100%')
        .margin({ bottom: 10 })
        .id('online_error_text')

      Text(`已保留关键字${this.keywordLabel()}，恢复网络后点击重试，将按该关键字重新筛选。本地书架不受影响。`)
        .fontSize(12)
        .fontColor(MUTED)
        .lineHeight(18)
        .textAlign(TextAlign.Center)
        .width('100%')
        .margin({ bottom: 18 })

      Row({ space: 10 }) {
        Text('重试')
          .fontSize(14)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFDF8')
          .textAlign(TextAlign.Center)
          .layoutWeight(1)
          .height(46)
          .backgroundColor(TERRACOTTA)
          .borderRadius(15)
          .id('online_retry_btn')
          .onClick(() => {
            this.retrySearch();
          })

        Text('打开本地书架')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor(FOREST)
          .textAlign(TextAlign.Center)
          .layoutWeight(1)
          .height(46)
          .backgroundColor('#E7F0E9')
          .borderRadius(15)
          .id('online_error_open_shelf')
          .onClick(() => {
            this.onOpenShelf();
          })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 26, bottom: 22 })
    .backgroundColor('#FCF2ED')
    .borderRadius(24)
    .border({ width: 1, color: '#EED4C8' })
    .id('online_error_panel')
  }

  @Builder
  EmptyPanel() {
    Column() {
      Stack({ alignContent: Alignment.Center }) {
        Row()
          .width(58)
          .height(58)
          .borderRadius(29)
          .backgroundColor('#EFE8DA')
        Text('空')
          .fontSize(23)
          .fontWeight(FontWeight.Bold)
          .fontColor('#8A7A62')
      }
      .margin({ bottom: 14 })

      Text('没有匹配的书')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
        .margin({ bottom: 8 })

      Text(`接口请求成功，但没有找到书名包含${this.keywordLabel()}的书。`)
        .fontSize(13)
        .fontColor(MUTED)
        .lineHeight(20)
        .textAlign(TextAlign.Center)
        .width('100%')
        .margin({ bottom: 8 })

      Text('可以换个关键词，或清空关键字后点击“检索”查看全部在线书目。')
        .fontSize(12)
        .fontColor('#A39C8E')
        .lineHeight(18)
        .textAlign(TextAlign.Center)
        .width('100%')
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 28, bottom: 26 })
    .backgroundColor(SURFACE)
    .borderRadius(24)
    .border({ width: 1, color: BORDER })
    .id('online_empty_panel')
  }

  @Builder
  IdlePanel() {
    Column() {
      Text('寻')
        .fontSize(26)
        .fontWeight(FontWeight.Bold)
        .fontColor(FOREST)
        .width(58)
        .height(58)
        .textAlign(TextAlign.Center)
        .backgroundColor('#E7F0E9')
        .borderRadius(20)
        .margin({ bottom: 14 })

      Text('输入书名关键字开始找书')
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
        .margin({ bottom: 8 })

      Text('点击“检索”会读取在线书目接口，再按书名关键字筛选；选中的书可以加入本地书架并长期保存。')
        .fontSize(12)
        .fontColor(MUTED)
        .lineHeight(19)
        .textAlign(TextAlign.Center)
        .width('100%')
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 28, bottom: 26 })
    .backgroundColor(SURFACE)
    .borderRadius(24)
    .border({ width: 1, color: BORDER })
    .id('online_idle_panel')
  }

  @Builder
  ResultSection() {
    Column() {
      Row() {
        Column({ space: 3 }) {
          Text('检索结果')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor(INK)
          Text(`关键字：${this.keywordLabel()} · 共 ${this.vm.onlineResults.length} 本`)
            .fontSize(12)
            .fontColor(MUTED)
        }
        .alignItems(HorizontalAlign.Start)

        Blank()

        Text('ONLINE')
          .fontSize(9)
          .letterSpacing(1.4)
          .fontWeight(FontWeight.Bold)
          .fontColor('#8A5A22')
          .padding({ left: 9, right: 9, top: 5, bottom: 5 })
          .backgroundColor('#F3E7D2')
          .borderRadius(11)
      }
      .width('100%')
      .margin({ bottom: 12 })

      ForEach(this.vm.onlineResults, (book: OnlineBook) => {
        Column() {
          Row({ space: 12 }) {
            Text(book.title.length > 0 ? book.title.substring(0, 1) : '书')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFDF8')
              .width(46)
              .height(62)
              .textAlign(TextAlign.Center)
              .backgroundColor(FOREST_LIGHT)
              .borderRadius(13)

            Column({ space: 5 }) {
              Row({ space: 6 }) {
                Text(book.title)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(INK)
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
                  .layoutWeight(1)
                if (this.vm.isInShelf(book.id)) {
                  Text('已在书架')
                    .fontSize(9)
                    .fontColor('#245C46')
                    .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                    .backgroundColor('#E7F0E9')
                    .borderRadius(7)
                }
              }
              .width('100%')

              Text(`作者：${book.author}`)
                .fontSize(12)
                .fontColor(MUTED)
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .width('100%')

              Text(`在线编号：${book.id}`)
                .fontSize(10)
                .fontColor('#A39C8E')
                .width('100%')
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Text('加入书架')
              .fontSize(12)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFDF8')
              .textAlign(TextAlign.Center)
              .height(38)
              .padding({ left: 11, right: 11 })
              .backgroundColor(FOREST)
              .borderRadius(13)
              .id(`online_add_${book.id}`)
              .onClick(() => {
                this.addBook(book);
              })
          }
          .width('100%')
        }
        .width('100%')
        .padding({ left: 14, right: 14, top: 14, bottom: 14 })
        .backgroundColor(SURFACE)
        .borderRadius(20)
        .border({ width: 1, color: BORDER })
        .margin({ bottom: 10 })
        .id(`online_book_${book.id}`)
      }, (book: OnlineBook) => book.id)
    }
    .width('100%')
  }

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
              .id('online_back')
              .onClick(() => {
                this.onBack();
              })

            Column({ space: 2 }) {
              Text('在线找书')
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Text('检索在线书目，把书收入本地书架')
                .fontSize(12)
                .fontColor(MUTED)
            }
            .alignItems(HorizontalAlign.Start)
            .margin({ left: 12 })

            Blank()

            Text('HTTP')
              .fontSize(9)
              .letterSpacing(1.5)
              .fontWeight(FontWeight.Bold)
              .fontColor('#8A5A22')
              .padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .backgroundColor('#F3E7D2')
              .borderRadius(12)
          }
          .width('100%')
          .margin({ top: 8, bottom: 18 })

          // 始终可进入本地书架，断网时也能正常查看
          Row({ space: 10 }) {
            Text('架')
              .fontSize(14)
              .fontWeight(FontWeight.Bold)
              .fontColor(FOREST)
              .width(30)
              .height(30)
              .textAlign(TextAlign.Center)
              .backgroundColor('#E7F0E9')
              .borderRadius(10)
            Column({ space: 2 }) {
              Text('本地书架')
                .fontSize(13)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Text(`已保存 ${this.vm.totalCount} 本，断网时也可以打开查看`)
                .fontSize(11)
                .fontColor(MUTED)
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Text('打开 →')
              .fontSize(12)
              .fontWeight(FontWeight.Bold)
              .fontColor(FOREST)
          }
          .width('100%')
          .padding({ left: 12, right: 12, top: 10, bottom: 10 })
          .backgroundColor('#EAF2EC')
          .borderRadius(17)
          .margin({ bottom: 14 })
          .id('online_open_shelf_bar')
          .onClick(() => {
            this.onOpenShelf();
          })

          // 接口地址与关键字
          Column() {
            Row() {
              Text('接口地址')
                .fontSize(13)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Blank()
              Text('可配置')
                .fontSize(10)
                .fontColor('#3E7A64')
                .padding({ left: 7, right: 7, top: 2, bottom: 2 })
                .backgroundColor('#E7F0E9')
                .borderRadius(7)
            }
            .width('100%')
            .margin({ bottom: 8 })

            TextInput({ text: this.vm.onlineApiUrl, placeholder: 'http://电脑IP:8080/books.json' })
              .width('100%')
              .height(46)
              .fontSize(13)
              .fontColor(INK)
              .placeholderColor('#ACA496')
              .caretColor(FOREST)
              .backgroundColor('#F8F4EB')
              .borderRadius(14)
              .padding({ left: 12, right: 12 })
              .id('online_api_input')
              .onChange((value: string) => {
                this.vm.onlineApiUrl = value;
              })

            Text('默认值在 config/AppConfig.ets 中配置，也可在此临时修改后重新检索。')
              .fontSize(10)
              .fontColor('#A39C8E')
              .lineHeight(15)
              .width('100%')
              .margin({ top: 6, bottom: 14 })

            Row() {
              Text('按书名检索')
                .fontSize(13)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Blank()
              Text('支持书名关键字模糊匹配')
                .fontSize(10)
                .fontColor('#A39C8E')
            }
            .width('100%')
            .margin({ bottom: 8 })

            Row({ space: 9 }) {
              TextInput({ text: this.vm.onlineKeyword, placeholder: '例如：鸿蒙、数学' })
                .layoutWeight(1)
                .height(50)
                .fontSize(15)
                .fontColor(INK)
                .placeholderColor('#ACA496')
                .caretColor(FOREST)
                .backgroundColor('#F8F4EB')
                .borderRadius(15)
                .padding({ left: 13, right: 13 })
                .id('online_keyword_input')
                .onChange((value: string) => {
                  this.vm.onlineKeyword = value;
                })

              Text(this.vm.onlineLoading ? '检索中' : '检索')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FFFDF8')
                .letterSpacing(1)
                .textAlign(TextAlign.Center)
                .width(82)
                .height(50)
                .backgroundColor(FOREST)
                .borderRadius(15)
                .opacity(this.vm.onlineLoading ? 0.62 : 1)
                .id('online_search_btn')
                .onClick(() => {
                  this.startSearch();
                })
            }
            .width('100%')
          }
          .width('100%')
          .padding({ left: 16, right: 16, top: 16, bottom: 16 })
          .backgroundColor(SURFACE)
          .borderRadius(24)
          .border({ width: 1, color: BORDER })
          .shadow({ radius: 16, color: '#101F2A24', offsetX: 0, offsetY: 6 })
          .margin({ bottom: 14 })

          // 加入书架结果提示（重复添加时保留）
          if (this.vm.onlineActionMessage.length > 0) {
            Row({ space: 10 }) {
              Text(this.vm.onlineActionType === 'success' ? '✓' : (this.vm.onlineActionType === 'duplicate' ? '↺' : '!'))
                .fontSize(13)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FFFDF8')
                .width(26)
                .height(26)
                .textAlign(TextAlign.Center)
                .backgroundColor(this.vm.onlineActionType === 'success' ? FOREST : (this.vm.onlineActionType === 'duplicate' ? '#B0763B' : TERRACOTTA))
                .borderRadius(9)

              Text(this.vm.onlineActionMessage)
                .fontSize(12)
                .fontColor(this.vm.onlineActionType === 'success' ? '#245C46' : (this.vm.onlineActionType === 'duplicate' ? '#80521F' : '#8B4532'))
                .lineHeight(18)
                .layoutWeight(1)
                .id('online_action_text')
            }
            .width('100%')
            .padding({ left: 13, right: 13, top: 11, bottom: 11 })
            .backgroundColor(this.vm.onlineActionType === 'success' ? '#E7F2EB' : (this.vm.onlineActionType === 'duplicate' ? '#FBF0DF' : '#FAEAE3'))
            .borderRadius(16)
            .margin({ bottom: 14 })
            .id('online_action_banner')
          }

          // 状态区
          if (this.vm.onlineLoading) {
            this.LoadingPanel()
          } else if (this.vm.onlineError.length > 0) {
            this.ErrorPanel()
          } else if (this.vm.onlineHasSearched && this.vm.onlineResults.length === 0) {
            this.EmptyPanel()
          } else if (this.vm.onlineResults.length > 0) {
            this.ResultSection()
          } else {
            this.IdlePanel()
          }

          // 底部说明
          Row({ space: 7 }) {
            Text('i')
              .fontSize(10)
              .fontWeight(FontWeight.Bold)
              .fontColor('#8A8275')
              .width(18)
              .height(18)
              .textAlign(TextAlign.Center)
              .border({ width: 1, color: '#BDB4A4' })
              .borderRadius(9)
            Text('在线书目按 id 去重写入 Bookshelf.db；重复添加会提示并保留原记录。')
              .fontSize(11)
              .fontColor('#918A7D')
              .lineHeight(17)
              .layoutWeight(1)
          }
          .width('100%')
          .padding({ left: 4, right: 4 })
          .margin({ top: 16 })
        }
        .width('100%')
        .constraintSize({ minHeight: '100%' })
        .padding({ left: 20, right: 20, bottom: 32 })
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