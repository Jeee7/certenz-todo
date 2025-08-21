import 'package:certenz/model/todo.dart';

abstract class TodoState {}

class TodoInitial extends TodoState {}

class FetchTodo extends TodoState {}

class TodoSuccessFetched extends TodoState {
  final TodoModel todo;

  TodoSuccessFetched(this.todo);

  // @override
  List<Object?> get props => [todo];
}

class TodoLoading extends TodoState {}

class AddTodo extends TodoState {}

class RemoveTodo extends TodoState {}

class TodoErrorFetched extends TodoState {}
