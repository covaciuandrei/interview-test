class NotesTable {
  static const String tableName = 'notes';

  static const String columnId = 'id';
  static const String columnTitle = 'title';
  static const String columnDescription = 'description';
  static const String columnCreatedAt = 'created_at';
  static const String columnModifiedAt = 'modified_at';

  static const String createTable = '''
    CREATE TABLE $tableName (
      $columnId TEXT PRIMARY KEY,
      $columnTitle TEXT NOT NULL,
      $columnDescription TEXT NOT NULL,
      $columnCreatedAt TEXT NOT NULL,
      $columnModifiedAt TEXT NOT NULL
    )
  ''';
}
