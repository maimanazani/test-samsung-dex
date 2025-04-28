import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/blocs/auth/auth_cubit.dart';
import 'package:flutter_boilerplate/modules/aliases.dart';
import 'package:flutter_boilerplate/modules/dependency_injection/di.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:universal_platform/universal_platform.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      configureDependencyInjection();

      if (UniversalPlatform.isAndroid) {
        await FlutterDisplayMode.setHighRefreshRate();
      }

      if (UniversalPlatform.isAndroid || UniversalPlatform.isIOS) {
        await SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ]);
      }
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      );

      runApp(const MyApp());
    },
    (error, stackTrace) {
      print('Caught error: $error');
      print('Stack trace: $stackTrace');
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(411, 890),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp.router(
            // debugShowMaterialGrid: true,
            debugShowCheckedModeBanner: false,
            routerDelegate: AutoRouterDelegate(
              appRouter,
              navigatorObservers: () => [],
            ),
            routeInformationParser: appRouter.defaultRouteParser(),
          );
        },
      ),
    );
  }
}
