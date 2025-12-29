class FeatureSeoSettingsTable {
  static const tableName = 'featured_seo_settings';

  static const createTable = '''
  CREATE TABLE $tableName (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    seo_title TEXT,
    seo_description TEXT,
    web_url TEXT
  )
  ''';
}
