import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_todo/data/repository/app_database.dart';
import 'package:equatable/equatable.dart';
part 'todo_list_event.dart';
part 'todo_list_state.dart';

class TodoListBloc extends Bloc<TodoListEvent, TodoListState> {
  final AppDatabase _appDatabase;

  TodoListBloc(this._appDatabase) : super(TodoListInitial()) {
    on<GetItemsEvent>(_getItems);
    on<AddItemEvent>(_addItem);
    on<RemoveItemEvent>(_removeItem);
  }

  //Получаем список
  Future<void> _getItems(
    GetItemsEvent event,
    Emitter<TodoListState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, erroeMessage: null));

    try {
      final List<TodoItem> items = await _appDatabase.getTodos();

      emit(state.copyWith(items: items, isLoading: false));
    } catch (e) {
      emit(state.copyWith(erroeMessage: e.toString(), isLoading: false));
    }
  }

  //Добавляем элемент
  Future<void> _addItem(AddItemEvent event, Emitter<TodoListState> emit) async {
    try {
      await _appDatabase.addTodo(event.title, event.description!);
      add(GetItemsEvent());
    } catch (e) {
      emit(state.copyWith(erroeMessage: e.toString(), isLoading: false));
    }
  }

  //Удаляем элемент
  Future<void> _removeItem(
    RemoveItemEvent event,
    Emitter<TodoListState> emit,
  ) async {
    final currentState = state;

    try {
      if (currentState.items.isNotEmpty) {
        final updatedItems = currentState.items
            .where((item) => item.id != event.id)
            .toList();
        emit(currentState.copyWith(items: updatedItems, isLoading: false));
      }

      await _appDatabase.deleteTodo(event.id);
    } catch (e) {
      emit(
        currentState.copyWith(
          items: currentState.items,
          erroeMessage: e.toString(),
          isLoading: false,
        ),
      );
    }
  }
}
