part of 'todo_list_bloc.dart';

sealed class TodoListEvent {
  const TodoListEvent();
}

class GetItemsEvent extends TodoListEvent {
  const GetItemsEvent();
}

class AddItemEvent extends TodoListEvent {
  final String title;
  final String? description;
  const AddItemEvent(this.title, this.description);
}

class RemoveItemEvent extends TodoListEvent {
  final int id;

  const RemoveItemEvent({required this.id});
}

