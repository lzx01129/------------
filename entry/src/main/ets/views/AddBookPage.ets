import { Book } from '../model/Book';
import { BookshelfViewModel } from '../viewmodel/BookshelfViewModel';
import { BORDER, FOREST, INK, MUTED, PAGE_BG, SURFACE, TERRACOTTA } from './Theme';

@Component
export struct AddBookPage {
  @ObjectLink vm: BookshelfViewModel;
  onBack: () => void = () => {
  };
  onOpenShelf: () => void = () => {
  };
  @State title: string = '';
  @State author: string = '';
  @State errorMessage: string = '';
  @State submitting: boolean = false;
  @State addedTitle: string = '';
  @State addedId: number = 0;

  private submit(): void {
    if (this.submitting) {
      return;
    }
    const cleanTitle = this.title.trim();
    const cleanAuthor = this.author.trim();
    if (cleanTitle.length === 0 && cleanAuthor.length === 0) {
      this.errorMessage = '书名和作者不能为空，请补填后再上架。';
      return;
    }
    if (cleanTitle.length === 0) {
      this.errorMessage = '书名不能为空或只包含空格，请补填书名。';
      return;
    }
    if (cleanAuthor.length === 0) {
      this.errorMessage = '作者不能为空或只包含空格，请补填作者。';
      return;
    }

    this.errorMessage = '';
    this.submitting = true;
    this.vm.addBook(cleanTitle, cleanAuthor).then((created: Book | null) => {
      this.submitting = false;
      if (created !== null) {
        this.addedTitle = created.title;
        this.addedId = created.id;
        this.title = '';
        this.author = '';
      } else {
        this.errorMessage = '上架失败，请检查后重试。';
      }
    });
  }

  @Builder
  FieldLabel(label: string, hint: string) {
    Row({ space: 6 }) {
      Text(label)
        .fontSize(13)
        .fontWeight(FontWeight.Medium)
        .fontColor(INK)
      Text('*')
        .fontSize(13)
        .fontColor(TERRACOTTA)
      Blank()
      Text(hint)
        .fontSize(10)
        .fontColor('#A39C8E')
    }
    .width('100%')
    .margin({ bottom: 8 })
  }

  @Builder
  SuccessPanel() {
    Column() {
      Stack({ alignContent: Alignment.Center }) {
        Row()
          .width(76)
          .height(76)
          .borderRadius(38)
          .backgroundColor('#E1EFE7')
        Text('✓')
          .fontSize(34)
          .fontWeight(FontWeight.Bold)
          .fontColor(FOREST)
      }
      .margin({ bottom: 18 })

      Text('新书已上架')
        .fontSize(13)
        .letterSpacing(1.2)
        .fontColor('#3E7A64')
        .margin({ bottom: 10 })

      Text(`《${this.addedTitle}》`)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
        .textAlign(TextAlign.Center)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .margin({ bottom: 10 })

      Text(`已分配唯一编号 #${this.addedId.toString().padStart(3, '0')}  ·  默认状态：未读`)
        .fontSize(12)
        .fontColor(MUTED)
        .textAlign(TextAlign.Center)
        .margin({ bottom: 26 })

      Row({ space: 10 }) {
        Text('继续上架')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor(FOREST)
          .textAlign(TextAlign.Center)
          .layoutWeight(1)
          .height(48)
          .backgroundColor('#E7F0E9')
          .borderRadius(16)
          .id('success_add_more')
          .onClick(() => {
            this.addedTitle = '';
            this.addedId = 0;
          })

        Text('去书架看看')
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor('#FFFDF8')
          .textAlign(TextAlign.Center)
          .layoutWeight(1)
          .height(48)
          .backgroundColor(FOREST)
          .borderRadius(16)
          .id('success_view_shelf')
          .onClick(() => {
            this.onOpenShelf();
          })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 24, right: 24, top: 34, bottom: 26 })
    .backgroundColor(SURFACE)
    .borderRadius(28)
    .border({ width: 1, color: BORDER })
    .shadow({ radius: 20, color: '#121F2A24', offsetX: 0, offsetY: 8 })
    .id('success_panel')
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
              .id('add_back')
              .onClick(() => {
                this.onBack();
              })

            Column({ space: 2 }) {
              Text('上架新书')
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
              Text('把一本好书，放进你的书架')
                .fontSize(12)
                .fontColor(MUTED)
            }
            .alignItems(HorizontalAlign.Start)
            .margin({ left: 12 })

            Blank()

            Text('NEW')
              .fontSize(9)
              .letterSpacing(1.5)
              .fontWeight(FontWeight.Bold)
              .fontColor('#8A5A22')
              .padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .backgroundColor('#F3E7D2')
              .borderRadius(12)
          }
          .width('100%')
          .margin({ top: 8, bottom: 22 })

          if (this.addedTitle.length > 0) {
            this.SuccessPanel()
          } else {
            // 温馨提示条
            Row({ space: 10 }) {
              Text('阅')
                .fontSize(12)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FFFDF8')
                .width(28)
                .height(28)
                .textAlign(TextAlign.Center)
                .backgroundColor('#B45A39')
                .borderRadius(9)

              Text('新书默认标记为“未读”，之后可在书架中随时修改。')
                .fontSize(12)
                .fontColor('#80523B')
                .layoutWeight(1)
                .lineHeight(18)
            }
            .width('100%')
            .padding({ left: 14, right: 14, top: 12, bottom: 12 })
            .backgroundColor('#F5E8DB')
            .borderRadius(18)
            .margin({ bottom: 16 })

            // 表单卡片
            Column() {
              Text('书目信息')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
                .fontColor(INK)
                .width('100%')
                .margin({ bottom: 18 })

              this.FieldLabel('书名', '必填')
              Column() {
                TextInput({ text: this.title, placeholder: '例如：活着' })
                  .width('100%')
                  .height(54)
                  .fontSize(16)
                  .fontColor(INK)
                  .placeholderColor('#ACA496')
                  .caretColor(FOREST)
                  .backgroundColor('#00000000')
                  .padding({ left: 14, right: 14 })
                  .maxLength(60)
                  .id('input_title')
                  .onChange((value: string) => {
                    this.title = value;
                  })
              }
              .width('100%')
              .height(54)
              .backgroundColor('#F8F4EB')
              .borderRadius(16)
              .border({ width: 1, color: '#EAE2D4' })
              .margin({ bottom: 18 })

              this.FieldLabel('作者', '必填')
              Column() {
                TextInput({ text: this.author, placeholder: '例如：余华' })
                  .width('100%')
                  .height(54)
                  .fontSize(16)
                  .fontColor(INK)
                  .placeholderColor('#ACA496')
                  .caretColor(FOREST)
                  .backgroundColor('#00000000')
                  .padding({ left: 14, right: 14 })
                  .maxLength(30)
                  .id('input_author')
                  .onChange((value: string) => {
                    this.author = value;
                  })
              }
              .width('100%')
              .height(54)
              .backgroundColor('#F8F4EB')
              .borderRadius(16)
              .border({ width: 1, color: '#EAE2D4' })
              .margin({ bottom: 16 })

              if (this.errorMessage.length > 0) {
                Row({ space: 9 }) {
                  Text('!')
                    .fontSize(12)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#FFFDF8')
                    .width(22)
                    .height(22)
                    .textAlign(TextAlign.Center)
                    .backgroundColor(TERRACOTTA)
                    .borderRadius(11)
                  Text(this.errorMessage)
                    .fontSize(12)
                    .fontColor('#99402A')
                    .lineHeight(18)
                    .layoutWeight(1)
                    .id('form_error_text')
                }
                .width('100%')
                .padding({ left: 12, right: 12, top: 10, bottom: 10 })
                .backgroundColor('#FAEAE3')
                .borderRadius(14)
                .margin({ bottom: 16 })
                .id('form_error')
              }

              Text(this.submitting ? '正在上架…' : '确认上架')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FFFDF8')
                .letterSpacing(1)
                .textAlign(TextAlign.Center)
                .width('100%')
                .height(54)
                .backgroundColor(FOREST)
                .borderRadius(18)
                .opacity(this.submitting ? 0.62 : 1)
                .id('btn_add_book')
                .onClick(() => {
                  this.submit();
                })
            }
            .width('100%')
            .padding({ left: 18, right: 18, top: 20, bottom: 20 })
            .backgroundColor(SURFACE)
            .borderRadius(26)
            .border({ width: 1, color: BORDER })
            .shadow({ radius: 18, color: '#101F2A24', offsetX: 0, offsetY: 7 })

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
              Text('书名或作者为空、仅含空格时不会写入数据库，已填内容会原样保留。')
                .fontSize(11)
                .fontColor('#918A7D')
                .lineHeight(17)
                .layoutWeight(1)
            }
            .width('100%')
            .padding({ left: 4, right: 4 })
            .margin({ top: 16 })
          }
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