import 'package:hive/hive.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 0) // Ensure typeId is unique across all your Hive models
class TodoModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final bool isDone;

  TodoModel({required this.id, required this.title, required this.isDone});
}
