import 'package:flutter/material.dart';
import 'package:flutter_application_1/cubits/states/one_state.dart';
import 'package:flutter_application_1/cubits/todo_cubit.dart';
import 'package:flutter_application_1/todo_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class TodosScreen extends StatefulWidget {
  const TodosScreen({super.key});

  @override
  State<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends State<TodosScreen> {
  final TextEditingController controller = TextEditingController();
  final uuid = Uuid();

  void _showAddTodoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Add Todo'),
          content: TextField(controller: controller, autofocus: true),
          actions: [
            TextButton(
              onPressed: () {
                controller.clear();
                Navigator.pop(context);
              },
              child: Text('cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<TodoCubit>().addTodo(
                  TodoModel(
                    id: uuid.v8(),
                    title: controller.text.toString(),
                    isDone: false,
                  ),
                );

                controller.clear();
                Navigator.pop(context);
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          if (state is LoadingTodo) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ErrorTodo) {
            return Center(child: Text(state.errMsg));
          } else if (state is LoadedTodo) {
            final todos = state.todos;
            return ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return ListTile(
                  title: Text(todo.title),
                  leading: InkWell(
                    onTap: () {
                      context.read<TodoCubit>().updateTodo(index, !todo.isDone);
                    },
                    child: Icon(
                      todo.isDone
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                    ),
                  ),
                );
              },
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddTodoDialog(context);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
