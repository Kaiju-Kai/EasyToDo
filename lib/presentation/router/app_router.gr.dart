// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i3;
import 'package:easy_todo/presentation/screens/todo_detail/todo_detail_screen.dart'
    as _i1;
import 'package:easy_todo/presentation/screens/todo_list/todo_list_screen.dart'
    as _i2;
import 'package:flutter/material.dart' as _i4;

/// generated route for
/// [_i1.TodoDetailScreen]
class TodoDetailRoute extends _i3.PageRouteInfo<TodoDetailRouteArgs> {
  TodoDetailRoute({int? id, _i4.Key? key, List<_i3.PageRouteInfo>? children})
    : super(
        TodoDetailRoute.name,
        args: TodoDetailRouteArgs(id: id, key: key),
        rawPathParams: {'id': id},
        initialChildren: children,
      );

  static const String name = 'TodoDetailRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<TodoDetailRouteArgs>(
        orElse: () => TodoDetailRouteArgs(id: pathParams.optInt('id')),
      );
      return _i1.TodoDetailScreen(id: args.id, key: args.key);
    },
  );
}

class TodoDetailRouteArgs {
  const TodoDetailRouteArgs({this.id, this.key});

  final int? id;

  final _i4.Key? key;

  @override
  String toString() {
    return 'TodoDetailRouteArgs{id: $id, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TodoDetailRouteArgs) return false;
    return id == other.id && key == other.key;
  }

  @override
  int get hashCode => id.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i2.TodoListScreen]
class TodoListRoute extends _i3.PageRouteInfo<void> {
  const TodoListRoute({List<_i3.PageRouteInfo>? children})
    : super(TodoListRoute.name, initialChildren: children);

  static const String name = 'TodoListRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i2.TodoListScreen();
    },
  );
}
