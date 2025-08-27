import 'package:book_store/core/navigation/route_data.dart';
import 'package:book_store/core/navigation/router_service.dart';

class NotFoundViewModel {
  NotFoundViewModel({required RouterService routerService})
    : _routerService = routerService;

  final RouterService _routerService;

  void navigateToHome() {
    _routerService.replaceAll([Path(name: '/')]);
  }
}
