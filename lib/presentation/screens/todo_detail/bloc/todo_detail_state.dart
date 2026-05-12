part of 'todo_detail_bloc.dart';

class TodoDetailState extends Equatable {
  final int itemId;
  final bool isLoading;
  final String? errorMessage;

  const TodoDetailState({
    this.itemId = 0,
    this.isLoading = false,
    this.errorMessage,
  });

  TodoDetailState copyWith({
    int? itemId,
    bool? isLoading,
    String? erroeMessage,
  }) {
    return TodoDetailState(
      itemId: itemId ?? this.itemId,
      isLoading: isLoading ?? false,
      errorMessage: erroeMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [itemId, isLoading, errorMessage];
}

final class TodoDetailInitial extends TodoDetailState {
  const TodoDetailInitial();
}
