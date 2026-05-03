import 'package:hive/hive.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 10) // Ensure typeId is unique across all your Hive models
class TodoModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final bool isDone;

  TodoModel({required this.id, required this.title, required this.isDone});

  TodoModel copyWith({
    String? id,
    String? title,
    bool? isDone,
  }) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }
}
