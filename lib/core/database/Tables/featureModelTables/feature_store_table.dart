class FeatureStoreTable {
  static const tableName = 'featured_stores';

  static const createTable = '''
  CREATE TABLE $tableName (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT
  )
  ''';
}
