import 'package:bloc/bloc.dart';
import 'package:easy_todo/data/repository/app_database.dart';
import 'package:equatable/equatable.dart';

part 'todo_detail_event.dart';
part 'todo_detail_state.dart';

class TodoDetailBloc extends Bloc<TodoDetailEvent, TodoDetailState> {
  TodoDetailBloc() : super(TodoDetailInitial()) {
    on<TodoDetailEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
