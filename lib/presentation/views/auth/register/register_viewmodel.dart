import 'package:aune_app/app/app.locator.dart';
import 'package:aune_app/app/app.router.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class RegisterViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  void showLoginView() {
    _navigationService.replaceWithLoginView();
  }
}
