import 'package:flutter/foundation.dart';
import 'package:parity_cube_project/core/database/Tables/featureModelTables/feature_deal_table.dart';
import 'package:parity_cube_project/core/database/Tables/featureModelTables/feature_seo_setting_table.dart';
import 'package:parity_cube_project/core/database/Tables/featureModelTables/feature_store_table.dart';
import 'package:parity_cube_project/core/database/Tables/popularModelTables/popular_deal_table.dart';
import 'package:parity_cube_project/core/database/Tables/popularModelTables/popular_seo_setting_table.dart';
import 'package:parity_cube_project/core/database/Tables/popularModelTables/popular_store_table.dart';
import 'package:parity_cube_project/core/database/Tables/topModelTables/deals_table.dart';
import 'package:parity_cube_project/core/database/Tables/topModelTables/seo_setting_table.dart';
import 'package:parity_cube_project/core/database/Tables/topModelTables/store_table.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'deals_app.db');
    if (kDebugMode) {
      print("the db path is $path");
    }
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(TopSeoSettingsTable.createTable);
    await db.execute(TopStoreTable.createTable);
    await db.execute(TopDealTable.createTable);
    await db.execute(FeatureSeoSettingsTable.createTable);
    await db.execute(FeatureStoreTable.createTable);
    await db.execute(FeatureDealTable.createTable);
    await db.execute(PopularSeoSettingsTable.createTable);
    await db.execute(PopularStoreTable.createTable);
    await db.execute(PopularDealTable.createTable);
  }
}
