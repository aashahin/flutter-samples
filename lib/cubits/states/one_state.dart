import 'package:flutter_application_1/todo_model.dart';

sealed class TodoState {}

class InitTodo extends TodoState {}

class LoadingTodo extends TodoState {}

class LoadedTodo extends TodoState {
  final List<TodoModel> todos;

  LoadedTodo(this.todos);
}

class ErrorTodo extends TodoState {
  final String errMsg;

  ErrorTodo(this.errMsg);
}
