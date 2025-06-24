import 'package:flutter_boilerplate/services/alert_service/alert_service.dart';
import 'package:flutter_boilerplate/utils/router/app_router.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RouterInjection {
  AppRouter router() => AppRouter(navigatorKey: AlertService.navigatorKey);
}
