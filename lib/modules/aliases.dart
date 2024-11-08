import 'package:flutter_boilerplate/models/env/env_model.dart';
import 'package:flutter_boilerplate/modules/dependency_injection/di.dart';
import 'package:flutter_boilerplate/utils/router/app_router.dart';

final EnvModel env = getIt<EnvModel>();
final AppRouter appRouter = getIt<AppRouter>();
