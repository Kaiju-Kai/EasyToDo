part of 'todo_list_bloc.dart';

class TodoListState extends Equatable {
  final List<TodoItem> items;
  final bool isLoading;
  final String? erroeMessage;

  const TodoListState({
    this.items = const [],
    this.isLoading = false,
    this.erroeMessage,
  });

  TodoListState copyWith({
    List<TodoItem>? items,
    bool? isLoading,
    String? erroeMessage,
  }) {
    return TodoListState(
      items: items ?? this.items,
      isLoading: isLoading ?? false,
      erroeMessage: erroeMessage ?? this.erroeMessage,
    );
  }

  @override
  List<Object?> get props => [items, isLoading, erroeMessage];
}

final class TodoListInitial extends TodoListState {
  const TodoListInitial();
}
