import { common } from '@kit.AbilityKit';
import { BookshelfViewModel } from '../viewmodel/BookshelfViewModel';
import { HomeView } from '../views/HomeView';
import { BookshelfPage } from '../views/BookshelfPage';
import { AddBookPage } from '../views/AddBookPage';
import { OnlineSearchPage } from '../views/OnlineSearchPage';
import { ProfilePage } from '../views/ProfilePage';
import { PAGE_BG } from '../views/Theme';

@Entry
@Component
struct Index {
  private pathStack: NavPathStack = new NavPathStack();
  @State viewModel: BookshelfViewModel = new BookshelfViewModel();

  aboutToAppear(): void {
    const context = getContext(this) as common.UIAbilityContext;
    this.viewModel.init(context);
  }

  @Builder
  PageMap(name: string) {
    if (name === 'bookshelf') {
      BookshelfPage({
        vm: this.viewModel,
        onBack: () => {
          this.pathStack.pop();
        },
        onAdd: () => {
          this.pathStack.pushPathByName('add', 0);
        }
      })
    } else if (name === 'add') {
      AddBookPage({
        vm: this.viewModel,
        onBack: () => {
          this.pathStack.pop();
        },
        onOpenShelf: () => {
          this.pathStack.pop();
          this.pathStack.pushPathByName('bookshelf', 0);
        }
      })
    } else if (name === 'online') {
      OnlineSearchPage({
        vm: this.viewModel,
        onBack: () => {
          this.pathStack.pop();
        },
        onOpenShelf: () => {
          this.pathStack.pop();
          this.pathStack.pushPathByName('bookshelf', 0);
        }
      })
    } else if (name === 'profile') {
      ProfilePage({
        vm: this.viewModel,
        onBack: () => {
          this.pathStack.pop();
        }
      })
    }
  }

  build() {
    Navigation(this.pathStack) {
      HomeView({
        vm: this.viewModel,
        onOpenShelf: () => {
          this.pathStack.pushPathByName('bookshelf', 0);
        },
        onOpenAdd: () => {
          this.pathStack.pushPathByName('add', 0);
        },
        onOpenOnline: () => {
          this.pathStack.pushPathByName('online', 0);
        },
        onOpenProfile: () => {
          this.pathStack.pushPathByName('profile', 0);
        }
      })
    }
    .navDestination(this.PageMap)
    .hideTitleBar(true)
    .mode(NavigationMode.Stack)
    .backgroundColor(PAGE_BG)
    .width('100%')
    .height('100%')
  }
}