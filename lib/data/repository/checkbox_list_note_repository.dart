import 'package:injectable/injectable.dart';

import 'package:flutter_starting_template/data/database/app_database.dart';
import 'package:flutter_starting_template/data/database/table/checkbox_list_notes_table.dart';
import 'package:flutter_starting_template/data/mappers/checkbox_list_note_mapper.dart';
import 'package:flutter_starting_template/data/models/checkbox_list_note.dart';

@injectable
class CheckboxListNoteRepository {
  CheckboxListNoteRepository(this._appDatabase, this._mapper);

  final AppDatabase _appDatabase;
  final CheckboxListNoteMapper _mapper;

  Future<CheckboxListNote?> get({required String id}) async {
    final db = await _appDatabase.database;
    final results = await db.query(
      CheckboxListNotesTable.tableName,
      where: '${CheckboxListNotesTable.columnId} = ?',
      whereArgs: [id],
    );
    if (results.isEmpty) return null;
    return _mapper.fromDatabase(results.first);
  }

  Future<List<CheckboxListNote>> getAll() async {
    final db = await _appDatabase.database;
    final results = await db.query(CheckboxListNotesTable.tableName);
    return results.map(_mapper.fromDatabase).toList();
  }

  Future<void> insert({required CheckboxListNote note}) async {
    final db = await _appDatabase.database;
    await db.insert(CheckboxListNotesTable.tableName, _mapper.toDatabase(note));
  }

  Future<void> update({required CheckboxListNote note}) async {
    final db = await _appDatabase.database;
    await db.update(
      CheckboxListNotesTable.tableName,
      _mapper.toDatabase(note),
      where: '${CheckboxListNotesTable.columnId} = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> delete({required String id}) async {
    final db = await _appDatabase.database;
    await db.delete(
      CheckboxListNotesTable.tableName,
      where: '${CheckboxListNotesTable.columnId} = ?',
      whereArgs: [id],
    );
  }
}
