import 'package:drift/drift.dart';

class TodoItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get filePaths => text().nullable()();
}

class TodoItem {
  final int? id;
  final String title;
  final String? description;
  final List<String>? filePaths;


  TodoItem({
    this.id,
    required this.title,
    this.description,
    this.filePaths,
  });
}
