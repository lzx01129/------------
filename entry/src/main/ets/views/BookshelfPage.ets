import { Book } from '../model/Book';
import { BookshelfViewModel } from '../viewmodel/BookshelfViewModel';
import {
  BORDER,
  coverColor,
  coverLightColor,
  FOREST,
  INK,
  MUTED,
  PAGE_BG,
  SURFACE,
  TERRACOTTA
} from './Theme';

@Component
export struct BookshelfPage {
  @ObjectLink vm: BookshelfViewModel;
  onBack: () => void = () => {
  };
  onAdd: () => void = () => {
  };
  @State keyword: string = '';
  @State filter: string = 'all';

  private filteredBooks(): Book[] {
    return this.vm.getBooksBy(this.keyword, this.filter);
  }

  private showToast(message: string): void {
    this.getUIContext().getPromptAction().showToast({
      message: message,
      duration: 1600
    });
  }

  private toggleRead(book: Book): void {
    this.vm.toggleReadState(book.id).then((success: boolean) => {
      if (success) {
        this.showToast(book.isRead ? '已改为未读' : '已标记为已读');
      } else if (this.vm.actionError.length > 0) {
        this.showToast(this.vm.actionError);
      }
    });
  }

  private confirmDelete(book: Book): void {
    AlertDialog.show({
      title: '删除这本书？',
      message: `《${book.title}》删除后将从书架和统计中移除，且无法恢复。`,
      autoCancel: true,
      alignment: DialogAlignment.Center,
      primaryButton: {
        value: '取消',
        fontColor: '#6F695E',
        action: () => {
        }
      },
      secondaryButton: {
        value: '确认删除',
        fontColor: TERRACOTTA,
        action: () => {
          this.vm.removeBook(book.id).then((success: boolean) => {
            if (success) {
              this.showToast('已删除');
            } else if (this.vm.actionError.length > 0) {
              this.showToast(this.vm.actionError);
            }
          });
        }
      }
    });
  }

  @Builder
  FilterTab(tabKey: string, label: string, count: number) {
    Text(`${label} ${count}`)
      .fontSize(12)
      .fontWeight(this.filter === tabKey ? FontWeight.Bold : FontWeight.Regular)
      .fontColor(this.filter === tabKey ? '#FFFDF8' : '#6F695E')
      .padding({ left: 14, right: 14, top: 8, bottom: 8 })
      .backgroundColor(this.filter === tabKey ? FOREST : '#EFE8DB')
      .borderRadius(16)
      .id(`filter_${tabKey}`)
      .onClick(() => {
        this.filter = tabKey;
      })
  }

  @Builder
  BookCard(book: Book) {
    Column() {
      Row() {
        // 书封
        Stack({ alignContent: Alignment.Center }) {
          Row()
            .width(5)
            .height('100%')
            .backgroundColor('#2EFFFFFF')
            .position({ x: 0, y: 0 })
          Text(book.title.substring(0, 1))
            .fontSize(21)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFDF8')
            .margin({ left: 5 })
          Row()
            .width(22)
            .height(2)
            .backgroundColor(coverLightColor(book.id))
            .position({ x: 12, y: 52 })
        }
        .width(46)
        .height(64)
        .backgroundColor(coverColor(book.id))
        .borderRadius(9)
        .clip(true)
        .margin({ right: 13 })

        Column({ space: 5 }) {
          Row({ space: 7 }) {
            Text(book.title)
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor(INK)
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
              .layoutWeight(1)
              .id(`book_title_${book.id}`)

            Text(book.isRead ? '已读' : '未读')
              .fontSize(10)
              .fontWeight(FontWeight.Medium)
              .fontColor(book.isRead ? '#245C46' : '#8A5A22')
              .padding({ left: 8, right: 8, top: 4, bottom: 4 })
              .backgroundColor(book.isRead ? '#E1EFE7' : '#F4E7D2')
              .borderRadius(9)
              .id(`book_status_${book.id}`)
          }
          .width('100%')
          .alignItems(VerticalAlign.Top)

          Text(`${book.author}  ·  编号 #${book.id.toString().padStart(3, '0')}`)
            .fontSize(11)
            .fontColor(MUTED)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .width('100%')
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')
      .alignItems(VerticalAlign.Top)

      Divider()
        .color('#EFE8DC')
        .strokeWidth(1)
        .margin({ top: 12, bottom: 10 })

      Row() {
        Row({ space: 5 }) {
          Text(book.isRead ? '↺' : '✓')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor(book.isRead ? '#6B6357' : '#245C46')
          Text(book.isRead ? '改为未读' : '标记已读')
            .fontSize(12)
            .fontWeight(FontWeight.Medium)
            .fontColor(book.isRead ? '#5F584E' : '#245C46')
        }
        .padding({ left: 12, right: 12, top: 8, bottom: 8 })
        .backgroundColor(book.isRead ? '#F1ECE2' : '#E3EFE8')
        .borderRadius(12)
        .id(`toggle_read_${book.id}`)
        .onClick(() => {
          this.toggleRead(book);
        })

        Blank()

        Row({ space: 4 }) {
          Text('删除')
            .fontSize(12)
            .fontWeight(FontWeight.Medium)
            .fontColor(TERRACOTTA)
        }
        .padding({ left: 12, right: 12, top: 8, bottom: 8 })
        .backgroundColor('#FAEBE4')
        .borderRadius(12)
        .id(`delete_book_${book.id}`)
        .onClick(() => {
          this.confirmDelete(book);
        })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 14, right: 14, top: 14, bottom: 12 })
    .backgroundColor(SURFACE)
    .borderRadius(20)
    .border({ width: 1, color: BORDER })
    .shadow({ radius: 12, color: '#0B1F2A24', offsetX: 0, offsetY: 4 })
  }

  @Builder
  EmptyShelf() {
    Column() {
      // 空书架插画
      Column() {
        Row({ space: 6 }) {
          Column().width(20).height(62).backgroundColor('#EAE1D2').borderRadius({ topLeft: 4, topRight: 4 })
          Column().width(18).height(78).backgroundColor('#E3D8C6').borderRadius({ topLeft: 4, topRight: 4 })
          Column().width(22).height(54).backgroundColor('#EDE5D8').borderRadius({ topLeft: 4, topRight: 4 })
        }
        .alignItems(VerticalAlign.Bottom)
        .height(80)

        Row()
          .width(92)
          .height(6)
          .backgroundColor('#CDBFA9')
          .borderRadius(3)
          .margin({ top: 5 })
      }
      .margin({ bottom: 24 })

      Text(this.keyword.trim().length > 0 || this.filter !== 'all' ? '没有找到符合条件的书' : '书架还是空的')
        .fontSize(21)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
        .margin({ bottom: 8 })

      Text(this.keyword.trim().length > 0 || this.filter !== 'all'
        ? '换个书名关键词，或清空筛选条件再试试。'
        : '从第一本书开始，\n把想读的、读过的都留在这里。')
        .fontSize(13)
        .fontColor(MUTED)
        .textAlign(TextAlign.Center)
        .lineHeight(21)
        .margin({ bottom: 22 })

      if (this.keyword.trim().length > 0 || this.filter !== 'all') {
        Text('清空筛选条件')
          .fontSize(13)
          .fontWeight(FontWeight.Medium)
          .fontColor(FOREST)
          .padding({ left: 20, right: 20, top: 11, bottom: 11 })
          .backgroundColor('#E5EEE7')
          .borderRadius(18)
          .id('reset_filter_button')
          .onClick(() => {
            this.keyword = '';
            this.filter = 'all';
          })
      } else {
        Text('＋  上架第一本书')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor('#FFFDF8')
          .padding({ left: 22, right: 22, top: 12, bottom: 12 })
          .backgroundColor(FOREST)
          .borderRadius(20)
          .id('empty_add_button')
          .onClick(() => {
            this.onAdd();
          })
      }
    }
    .width('100%')
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
    .padding({ bottom: 50 })
  }

  build() {
    NavDestination() {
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
            .id('shelf_back')
            .onClick(() => {
              this.onBack();
            })

          Column({ space: 2 }) {
            Text('我的书架')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor(INK)
            Text(`共 ${this.vm.totalCount} 本 · 已读 ${this.vm.readCount} 本`)
              .fontSize(12)
              .fontColor(MUTED)
              .id('shelf_summary')
          }
          .alignItems(HorizontalAlign.Start)
          .margin({ left: 12 })

          Blank()

          Text('＋')
            .fontSize(23)
            .fontColor('#FFFDF8')
            .width(42)
            .height(42)
            .textAlign(TextAlign.Center)
            .backgroundColor(FOREST)
            .borderRadius(21)
            .id('shelf_add_button')
            .onClick(() => {
              this.onAdd();
            })
        }
        .width('100%')
        .margin({ top: 8, bottom: 16 })

        // 搜索框
        Search({ value: this.keyword, placeholder: '按书名查询' })
          .width('100%')
          .height(48)
          .backgroundColor(SURFACE)
          .borderRadius(18)
          .border({ width: 1, color: BORDER })
          .placeholderColor('#A39C8E')
          .textFont({ size: 14 })
          .margin({ bottom: 12 })
          .id('search_title')
          .onChange((value: string) => {
            this.keyword = value;
          })

        // 阅读状态筛选
        Row({ space: 8 }) {
          this.FilterTab('all', '全部', this.vm.totalCount)
          this.FilterTab('unread', '未读', this.vm.unreadCount)
          this.FilterTab('read', '已读', this.vm.readCount)
          Blank()
          Text('按上架时间')
            .fontSize(10)
            .fontColor('#A29A8B')
        }
        .width('100%')
        .margin({ bottom: 14 })

        if (this.vm.isLoading) {
          Column({ space: 12 }) {
            LoadingProgress()
              .width(36)
              .height(36)
              .color(FOREST)
            Text('正在翻开书架…')
              .fontSize(13)
              .fontColor(MUTED)
          }
          .width('100%')
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center)
        } else if (this.vm.loadError.length > 0 && this.vm.books.length === 0) {
          Column({ space: 12 }) {
            Text('加载遇到问题')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor(INK)
            Text(this.vm.loadError)
              .fontSize(13)
              .fontColor(MUTED)
          }
          .width('100%')
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center)
        } else if (this.filteredBooks().length === 0) {
          this.EmptyShelf()
        } else {
          List({ space: 10 }) {
            ForEach(this.filteredBooks(), (book: Book) => {
              ListItem() {
                this.BookCard(book)
              }
            }, (book: Book) => `${book.id}_${book.title}_${book.author}_${book.isRead ? 1 : 0}`)
          }
          .width('100%')
          .layoutWeight(1)
          .scrollBar(BarState.Off)
          .edgeEffect(EdgeEffect.Spring)
          .padding({ bottom: 24 })
        }
      }
      .width('100%')
      .height('100%')
      .padding({ left: 20, right: 20 })
      .backgroundColor(PAGE_BG)
    }
    .hideTitleBar(true)
    .backgroundColor(PAGE_BG)
  }
}