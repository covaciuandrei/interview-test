class CheckboxListNotesTable {
  static const String tableName = 'checkbox_list_notes';

  static const String columnId = 'id';
  static const String columnText = 'text';
  static const String columnIsChecked = 'is_checked';
  static const String columnCreatedAt = 'created_at';
  static const String columnModifiedAt = 'modified_at';

  static const String createTable = '''
    CREATE TABLE $tableName (
      $columnId TEXT PRIMARY KEY,
      $columnText TEXT NOT NULL,
      $columnIsChecked INTEGER NOT NULL DEFAULT 0,
      $columnCreatedAt TEXT NOT NULL,
      $columnModifiedAt TEXT NOT NULL
    )
  ''';
}
