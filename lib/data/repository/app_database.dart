import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:easy_todo/domain/models/todo_item.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [TodoItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    if (kIsWeb) {
      return driftDatabase(name: 'todo_database');
    }
    
    return driftDatabase(
      name: 'todo_database',
      native: DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }

  Future<List<TodoItem>> getTodos() async {
    final rows = await select(todoItems).get();
    return rows.map((row) => TodoItem(
      id: row.id,
      title: row.title,
      description: row.description,
    )).toList();
  }

  Future<void> addTodo(String title, String description) {
    return into(todoItems).insert(TodoItemsCompanion.insert(
      title: title,
      description: Value(description),
    ));
  }

  Future<void> editTodo(TodoItem item) {
    return update(todoItems).replace(TodoItemsCompanion(
      id: Value(item.id),
      title: Value(item.title),
      description: Value(item.description),
    ));
  }

  // Future<void> addFilesToItem(int id) {
  //   //return update(todoItems).insert(TodoItemsCompanion.insert(title: title))
  // }

  Future<void> deleteTodo(int id) {
    return (delete(todoItems)..where((t) => t.id.equals(id))).go();
  }
}
