import 'package:parity_cube_project/core/database/app_database.dart';
import 'package:parity_cube_project/features/data/model/top_model_main.dart';
import 'package:sqflite/sqflite.dart';


class TopLocalDataSource {
  final AppDatabase db;

  TopLocalDataSource(this.db);

  Future<void> cacheDealModel(TopModel model) async {
    final database = await db.database;
    await database.insert(
      'seo_settings',
      model.seoSettings.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    for (final deal in model.deals) {
      int? storeId;

      if (deal.store != null) {
        storeId = await database.insert(
          'stores',
          deal.store!.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await database.insert('deals', {
        'id': deal.id,
        'comments_count': deal.commentsCount,
        'created_at': deal.createdAt,
        'image_medium': deal.imageMedium,
        'store_id': storeId,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
  }

  Future<TopModel> getCachedDeals() async {
    final database = await db.database;
    final seo = await database.query('seo_settings', limit: 1);

    final dealsRaw = await database.rawQuery('''
    SELECT deals.*, stores.name as store_name
    FROM deals
    LEFT JOIN stores ON deals.store_id = stores.id
  ''');

    return TopModel(
      seoSettings: SeoSettings.fromJson(seo.first),
      deals:
          dealsRaw.map((e) {
            return Deal(
              id: e['id'] as int,
              commentsCount: e['comments_count'] as int,
              createdAt: e['created_at'] as String,
              imageMedium: e['image_medium'] as String,
              store:
                  e['store_name'] != null
                      ? Store(name: e['store_name'] as String)
                      : null,
            );
          }).toList(),
    );
  }

  Future<void> deleteAllFromTable() async {
    final database = await db.database;
    await database.delete('seo_settings');
    await database.delete('stores');
    await database.delete('deals');
  }
}
