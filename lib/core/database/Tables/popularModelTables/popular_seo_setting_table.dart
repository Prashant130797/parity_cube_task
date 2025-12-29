class PopularSeoSettingsTable {
  static const tableName = 'popular_seo_settings';

  static const createTable = '''
  CREATE TABLE $tableName (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    seo_title TEXT,
    seo_description TEXT,
    web_url TEXT
  )
  ''';
}
