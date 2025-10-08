import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'package:tafeel_task/injection.config.dart';

final GetIt getIt = GetIt.instance;

@injectableInit
Future<void> configureInjection() async {
  await GetItInjectableX(getIt).init();
}
