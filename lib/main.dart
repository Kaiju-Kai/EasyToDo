import 'package:easy_todo/data/repository/app_database.dart';
import 'package:easy_todo/presentation/router/app_router.dart';
import 'package:easy_todo/presentation/screens/todo_list/bloc/todo_list_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter();
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AppDatabase>(create: (context) => AppDatabase()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TodoListBloc>(
            create: (context) => TodoListBloc(context.read<AppDatabase>())..add(GetItemsEvent()),
          ),
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'EasyTodo',
          theme: ThemeData(useMaterial3: true, extensions: [SkeletonizerConfigData()]),
          routerConfig: appRouter.config(),
        ),
      ),
    );
  }
}
