import 'package:injectable/injectable.dart';

import 'package:flutter_starting_template/data/database/app_database.dart';
import 'package:flutter_starting_template/data/database/table/notes_table.dart';
import 'package:flutter_starting_template/data/mappers/note_mapper.dart';
import 'package:flutter_starting_template/data/models/note.dart';

@injectable
class NoteRepository {
  NoteRepository(this._appDatabase, this._mapper);

  final AppDatabase _appDatabase;
  final NoteMapper _mapper;

  Future<Note?> get({required String id}) async {
    final db = await _appDatabase.database;
    final results = await db.query(
      NotesTable.tableName,
      where: '${NotesTable.columnId} = ?',
      whereArgs: [id],
    );
    if (results.isEmpty) return null;
    return _mapper.fromDatabase(results.first);
  }

  Future<List<Note>> getAll() async {
    final db = await _appDatabase.database;
    final results = await db.query(NotesTable.tableName);
    return results.map(_mapper.fromDatabase).toList();
  }

  Future<void> insert({required Note note}) async {
    final db = await _appDatabase.database;
    await db.insert(NotesTable.tableName, _mapper.toDatabase(note));
  }

  Future<void> update({required Note note}) async {
    final db = await _appDatabase.database;
    await db.update(
      NotesTable.tableName,
      _mapper.toDatabase(note),
      where: '${NotesTable.columnId} = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> delete({required String id}) async {
    final db = await _appDatabase.database;
    await db.delete(
      NotesTable.tableName,
      where: '${NotesTable.columnId} = ?',
      whereArgs: [id],
    );
  }
}
