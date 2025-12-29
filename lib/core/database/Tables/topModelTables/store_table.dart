class TopStoreTable {
  static const tableName = 'stores';

  static const createTable = '''
  CREATE TABLE $tableName (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT
  )
  ''';
}
