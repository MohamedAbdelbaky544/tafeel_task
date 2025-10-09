import 'package:tafeel_task/core/presentation/utils/routing/route_info.dart';
import 'package:tafeel_task/users/presentation/pages/user_details_page.dart';
import 'package:tafeel_task/users/presentation/pages/user_list_page.dart';

class Routes {
  Routes._();
  static Routes I = Routes._();
  final List<RouteInfo> route = [
    RouteInfo(
      path: UserListPage.path,
      builder: (context, state) => const UserListPage(),
      routes: [
        RouteInfo(
          path: UserDetailsPage.path,
          builder: (context, state) =>
              UserDetailsPage(id: int.parse(state.uri.queryParameters['id']!)),
        ),
      ],
    ),
  ];
}
