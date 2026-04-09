import 'package:injectable/injectable.dart';

import 'package:flutter_starting_template/data/database/table/notes_table.dart';
import 'package:flutter_starting_template/data/models/note.dart';

@injectable
class NoteMapper {
  Note fromDatabase(Map<String, dynamic> row) => Note(
        id: row[NotesTable.columnId] as String,
        title: row[NotesTable.columnTitle] as String,
        description: row[NotesTable.columnDescription] as String,
        createdAt: DateTime.parse(row[NotesTable.columnCreatedAt] as String),
        modifiedAt: DateTime.parse(row[NotesTable.columnModifiedAt] as String),
      );

  Map<String, dynamic> toDatabase(Note note) => {
        NotesTable.columnId: note.id,
        NotesTable.columnTitle: note.title,
        NotesTable.columnDescription: note.description,
        NotesTable.columnCreatedAt: note.createdAt.toIso8601String(),
        NotesTable.columnModifiedAt: note.modifiedAt.toIso8601String(),
      };
}
