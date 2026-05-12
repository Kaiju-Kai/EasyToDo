import 'package:auto_route/auto_route.dart';
import 'package:easy_todo/presentation/router/app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: TodoListRoute.page,
      path: '/',
      initial: true,
    ),
    AutoRoute(
      page: TodoDetailRoute.page,
      path: '/todo-detail/:id',
    ),
  ];
}
