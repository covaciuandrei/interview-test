import 'package:injectable/injectable.dart';

import 'package:flutter_starting_template/data/database/table/checkbox_list_notes_table.dart';
import 'package:flutter_starting_template/data/models/checkbox_list_note.dart';

@injectable
class CheckboxListNoteMapper {
  CheckboxListNote fromDatabase(Map<String, dynamic> row) => CheckboxListNote(
        id: row[CheckboxListNotesTable.columnId] as String,
        text: row[CheckboxListNotesTable.columnText] as String,
        isChecked: (row[CheckboxListNotesTable.columnIsChecked] as int) == 1,
        createdAt: DateTime.parse(
            row[CheckboxListNotesTable.columnCreatedAt] as String),
        modifiedAt: DateTime.parse(
            row[CheckboxListNotesTable.columnModifiedAt] as String),
      );

  Map<String, dynamic> toDatabase(CheckboxListNote note) => {
        CheckboxListNotesTable.columnId: note.id,
        CheckboxListNotesTable.columnText: note.text,
        CheckboxListNotesTable.columnIsChecked: note.isChecked ? 1 : 0,
        CheckboxListNotesTable.columnCreatedAt:
            note.createdAt.toIso8601String(),
        CheckboxListNotesTable.columnModifiedAt:
            note.modifiedAt.toIso8601String(),
      };
}
