import 'package:flutter_boilerplate/utils/router/app_router.dart';
import 'package:grock/grock.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RouterInjection {
  AppRouter router() => AppRouter(navigatorKey: Grock.navigationKey);
}
