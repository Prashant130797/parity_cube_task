import 'package:parity_cube_project/core/database/app_database.dart';
import 'package:parity_cube_project/features/data/model/popular_model.dart';
import 'package:sqflite/sqflite.dart';

class PopularLocalDataSource {
  final AppDatabase db;

  PopularLocalDataSource(this.db);

  Future<void> cachePopularDealModel(PopularModel model) async {
    final database = await db.database;
    await database.insert(
      'popular_seo_settings',
      model.seoSettings.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    for (final deal in model.deals) {
      int? storeId;

      if (deal.store != null) {
        storeId = await database.insert(
          'popular_stores',
          deal.store!.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await database.insert('popular_deals', {
        'id': deal.id,
        'comments_count': deal.commentsCount,
        'created_at': deal.createdAt,
        'image_medium': deal.imageMedium,
        'store_id': storeId,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
  }

  Future<PopularModel> getPopularCachedDeals() async {
    final database = await db.database;
    final seo = await database.query('popular_seo_settings', limit: 1);

    final dealsRaw = await database.rawQuery('''
    SELECT popular_deals.*, popular_stores.name as store_name
    FROM popular_deals
    LEFT JOIN popular_stores ON popular_deals.store_id = popular_stores.id
  ''');

    return PopularModel(
      seoSettings: PopularSeoSettings.fromJson(seo.first),
      deals:
          dealsRaw.map((e) {
            return PopularDeal(
              id: e['id'] as int,
              commentsCount: e['comments_count'] as int,
              createdAt: e['created_at'] as String,
              imageMedium: e['image_medium'] as String,
              store:
                  e['store_name'] != null
                      ? PopularStore(name: e['store_name'] as String)
                      : null,
            );
          }).toList(),
    );
  }

  Future<void> deleteAllFeatureDataFromTable() async {
    final database = await db.database;
    await database.delete('popular_seo_settings');
    await database.delete('popular_stores');
    await database.delete('popular_deals');
  }
}
