import 'package:parity_cube_project/core/database/app_database.dart';
import 'package:parity_cube_project/features/data/model/featured_model.dart';
import 'package:sqflite/sqflite.dart';

class FeaturedLocalDataSource {
  final AppDatabase db;

  FeaturedLocalDataSource(this.db);

  Future<void> cacheFeatureDealModel(FeaturedModel model) async {
    final database = await db.database;
    await database.insert(
      'featured_seo_settings',
      model.seoSettings.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    for (final deal in model.deals) {
      int? storeId;

      if (deal.store != null) {
        storeId = await database.insert(
          'featured_stores',
          deal.store!.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await database.insert('featured_deals', {
        'id': deal.id,
        'comments_count': deal.commentsCount,
        'created_at': deal.createdAt,
        'image_medium': deal.imageMedium,
        'store_id': storeId,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
  }

  Future<FeaturedModel> getFeatuedCachedDeals() async {
    final database = await db.database;
    final seo = await database.query('featured_seo_settings', limit: 1);

    final dealsRaw = await database.rawQuery('''
    SELECT featured_deals.*, featured_stores.name as store_name
    FROM featured_deals
    LEFT JOIN featured_stores ON featured_deals.store_id = featured_stores.id
  ''');

    return FeaturedModel(
      seoSettings: FeaturedSeoSettings.fromJson(seo.first),
      deals:
          dealsRaw.map((e) {
            return FeaturedDeal(
              id: e['id'] as int,
              commentsCount: e['comments_count'] as int,
              createdAt: e['created_at'] as String,
              imageMedium: e['image_medium'] as String,
              store:
                  e['store_name'] != null
                      ? FeaturedStore(name: e['store_name'] as String)
                      : null,
            );
          }).toList(),
    );
  }

  Future<void> deleteAllFeatureDataFromTable() async {
    final database = await db.database;
    await database.delete('featured_seo_settings');
    await database.delete('featured_stores');
    await database.delete('featured_deals');
  }
}
