import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class AddTodo extends TodoEvent {
  final int userId;
  final int id;
  final String title;
  final bool completed;

  AddTodo(
      {required this.userId,
      required this.id,
      required this.title,
      required this.completed});

  @override
  List<Object?> get props => [userId, id, title, completed];
}
