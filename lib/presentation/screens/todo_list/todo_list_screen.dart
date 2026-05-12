import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:easy_todo/presentation/router/app_router.gr.dart';
import 'package:easy_todo/presentation/screens/todo_list/bloc/todo_list_bloc.dart';
import 'package:easy_todo/presentation/screens/widgets/todo_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 35, 9, 80),
      appBar: TodoAppBar(
        showLeading: false,
        showActions: true,
        pageTitle: 'EasyTodo',
      ),
      body: BlocBuilder<TodoListBloc, TodoListState>(
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              context.read<TodoListBloc>().add(GetItemsEvent());
            },
            child: Skeletonizer(
              enabled: state.isLoading,
              enableSwitchAnimation: true,
              effect: const ShimmerEffect(
                baseColor: Color.fromARGB(255, 206, 178, 255),
                highlightColor: Colors.deepPurple,
                duration: Duration(seconds: 2),
              ),
              child: ListView.builder(
                itemCount: state.items.length,
                padding: EdgeInsets.only(top: 4.0),
                itemBuilder: (context, index) {
                  final item = state.items[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 4.0,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        context.pushRoute(TodoDetailRoute(id: index));
                      },
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.deepPurple,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                          Dismissible(
                            key: Key('todo_${item.id}'),
                            direction: DismissDirection.endToStart,
                            onDismissed: (direction) {
                              context.read<TodoListBloc>().add(
                                RemoveItemEvent(id: item.id),
                              );
                            },
                            background: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.deepPurple,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 20.0),
                                  child: Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            child: SizedBox(
                              height: 80,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 60,
                                      child: Icon(
                                        Icons.double_arrow,
                                        size: 40,
                                        color: Colors.deepPurple,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        '${item.title}',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: SizedBox(
        width: 65,
        height: 65,
        child: FloatingActionButton(
          onPressed: () {
            _showCreateDialog(context);
          },
          backgroundColor: Colors.deepPurple,
          child: Icon(Icons.add, size: 40, color: Colors.white),
          shape: CircleBorder(),
          elevation: 0,
        ),
      ),
    );
  }

  Future<void> _showCreateDialog(BuildContext context) {
    final TextEditingController _titleController = TextEditingController();
    final TextEditingController _descriptionController = TextEditingController();

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Новая запись'),
          content: SizedBox(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Название',
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _descriptionController,
                  minLines: 3,
                  maxLines: null,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Описание',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Отмена'),
              onPressed: () {
                context.pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Добавить'),
              onPressed: () {
                context.read<TodoListBloc>().add(
                  AddItemEvent(
                    _titleController.text,
                    _descriptionController.text,
                  ),
                );
                context.pop();
              },
            ),
          ],
        );
      },
    );
  }
}
