part of 'todo_detail_bloc.dart';

sealed class TodoDetailEvent{
  const TodoDetailEvent();
}

class GetItemEvent extends TodoDetailEvent{
  final int id;

  const GetItemEvent(this.id);
}

class AddFileEvent extends TodoDetailEvent{
  final int id;
  
  const AddFileEvent(this.id);
}

class RemoveFileEvent extends TodoDetailEvent{
  final int id;
  
  const RemoveFileEvent(this.id);
}
