import 'package:aune_app/presentation/bottom_sheets/notice/notice_sheet.dart';
import 'package:aune_app/presentation/dialogs/info_alert/info_alert_dialog.dart';
import 'package:aune_app/presentation/views/home/home_view.dart';
import 'package:aune_app/presentation/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:aune_app/presentation/views/main/main_view.dart';
import 'package:aune_app/presentation/views/auth/login/login_view.dart';
import 'package:aune_app/presentation/views/auth/register/register_view.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    MaterialRoute(page: MainView),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: RegisterView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    // @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
