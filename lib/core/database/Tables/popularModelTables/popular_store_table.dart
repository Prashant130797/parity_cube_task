class PopularStoreTable {
  static const tableName = 'popular_stores';
  static const createTable = '''
  CREATE TABLE $tableName (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT
  )
  ''';
}
