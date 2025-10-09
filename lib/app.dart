import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:tafeel_task/core/presentation/themes/app_theme.dart';
import 'package:tafeel_task/core/presentation/utils/generated/translation/translations.dart';
import 'package:tafeel_task/core/presentation/utils/routing/route_info.dart';
import 'package:tafeel_task/core/presentation/utils/routing/router.dart';
import 'package:tafeel_task/users/presentation/pages/user_list_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

    return MaterialApp.router(
      locale: Locale('en'),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: Translations.localizationsDelegates,
      supportedLocales: Translations.supportedLocales,
      theme: Theme.of(context).appTheme(Brightness.light).getThemeData(),
      themeMode: ThemeMode.light,
      routerConfig: _goRouterConfig,
      builder: (context, widget) {
        return MediaQuery.withClampedTextScaling(
          minScaleFactor: 0.8,
          maxScaleFactor: 1.2,
          child: Builder(
            builder: (context) {
              if (widget == null) {
                return const SizedBox();
              }
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: SafeArea(
                  top: false,
                  left: false,
                  right: false,
                  child: widget,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter _goRouterConfig = GoRouter(
  initialLocation: UserListPage.path,
  navigatorKey: _rootNavigatorKey,
  routes: _getRoutes(Routes.I.route),
);

List<RouteBase> _getRoutes(List<RouteInfo>? routes) => (routes ?? [])
    .map(
      (subRoute) => GoRoute(
        path: subRoute.path,
        name: subRoute.name ?? subRoute.path,
        builder: (context, state) => subRoute.builder(context, state),
        routes: _getRoutes(subRoute.routes),
      ),
    )
    .toList();
