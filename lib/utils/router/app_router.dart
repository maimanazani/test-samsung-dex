import 'package:auto_route/auto_route.dart';
import 'package:flutter_boilerplate/pages/home_page.dart';
import 'package:flutter_boilerplate/pages/login/login_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter({super.navigatorKey});
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: LoginRoute.page, initial: true),
  ];

  @override
  List<AutoRouteGuard> get guards => [];
}
