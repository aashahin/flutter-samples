import 'package:flutter_application_1/cubits/states/one_state.dart';
import 'package:flutter_application_1/todo_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(InitTodo());

  void fetchTodos() {
    emit(LoadingTodo());

    try {
      final box = Hive.box("todo");
      // final data = box.values;

      emit(LoadedTodo(List.from(box.values)));
    } catch (error) {
      emit(ErrorTodo('FetchTodos: ${error.toString()}'));
    }
  }

  void addTodo(TodoModel todo) {
    try {
      final box = Hive.box('todo');
      box.add(todo);

      emit(LoadedTodo(List.from(box.values)));
    } catch (e) {
      emit(ErrorTodo('AddTodo: ${e.toString()}'));
    }
  }

  void updateTodo(int index, bool isDone) {
    try {
      final box = Hive.box('todo');
      final TodoModel todo = box.getAt(index);
      box.putAt(index, todo.copyWith(isDone: isDone));

      emit(LoadedTodo(List.from(box.values)));
    } catch (e) {
      print('UpdateTodo Error: ${e.toString()}');
      emit(ErrorTodo('UpdateTodo Error: ${e.toString()}'));
    }
  }
}
