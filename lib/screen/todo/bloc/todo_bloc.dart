import 'package:certenz/screen/todo/bloc/todo_event.dart';
import 'package:certenz/screen/todo/bloc/todo_state.dart';
import 'package:certenz/service/todo_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoServices todoServices;

  TodoBloc({required this.todoServices}) : super(TodoInitial()) {
    // on<FetchTodo>(_onFetchTodo);
  }

  Future<void> _onFetchTodo(
    FetchTodo event,
    Emitter<TodoState> emit,
  ) async {
    try {} catch (e) {
      debugPrint('e');
    }
  }
}
