class PopularDealTable {
  static const tableName = 'popular_deals';

  static const createTable = '''
  CREATE TABLE $tableName (
    id INTEGER PRIMARY KEY,
    comments_count INTEGER,
    created_at TEXT,
    image_medium TEXT,
    store_id INTEGER,
    FOREIGN KEY (store_id) REFERENCES stores (id)
  )
  ''';
}
