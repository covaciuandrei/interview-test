import 'package:flutter_starting_template/data/models/checkbox_list_note.dart';
import 'package:flutter_starting_template/data/models/note.dart';

/// A sealed class that unifies [Note] and a checklist group of [CheckboxListNote]
/// for display in the Home screen grid.
sealed class HomeNoteItem {
  String get id;
  String get title;
  String get preview;
  DateTime get modifiedAt;
}

final class HomeNote extends HomeNoteItem {
  final Note note;

  HomeNote(this.note);

  @override
  String get id => note.id;

  @override
  String get title => note.title;

  @override
  String get preview => note.description;

  @override
  DateTime get modifiedAt => note.modifiedAt;
}

final class HomeChecklistNote extends HomeNoteItem {
  final String _id;
  final String _title;
  final List<CheckboxListNote> items;
  final DateTime _modifiedAt;

  HomeChecklistNote({
    required String id,
    required String title,
    required this.items,
    required DateTime modifiedAt,
  })  : _id = id,
        _title = title,
        _modifiedAt = modifiedAt;

  @override
  String get id => _id;

  @override
  String get title => _title;

  @override
  String get preview =>
      items.map((i) => '${i.isChecked ? '☑' : '☐'} ${i.text}').join('\n');

  @override
  DateTime get modifiedAt => _modifiedAt;
}
