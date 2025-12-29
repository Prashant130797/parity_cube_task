import 'dart:convert';

import 'package:parity_cube_project/common_Utils/date_formatter.dart';

class PopularModel {
  PopularSeoSettings seoSettings;
  List<PopularDeal> deals;

  PopularModel({required this.seoSettings, required this.deals});

  factory PopularModel.fromRawJson(String str) =>
      PopularModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PopularModel.fromJson(Map<String, dynamic> json) => PopularModel(
    seoSettings: PopularSeoSettings.fromJson(json["seo_settings"]),
    deals: List<PopularDeal>.from(
      json["deals"].map((x) => PopularDeal.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "seo_settings": seoSettings.toJson(),
    "deals": List<dynamic>.from(deals.map((x) => x.toDb())),
  };
}

class PopularDeal {
  int id;
  int commentsCount;
  String createdAt;
  String imageMedium;
  PopularStore? store;

  PopularDeal({
    required this.id,
    required this.commentsCount,
    required this.createdAt,
    required this.imageMedium,
    this.store,
  });

  factory PopularDeal.fromJson(Map<String, dynamic> json) => PopularDeal(
    id: json["id"],
    commentsCount: json["comments_count"],
    createdAt: json["created_at"],
    imageMedium: json["image_medium"],
    store: json["store"] != null ? PopularStore.fromJson(json["store"]) : null,
  );

  Map<String, dynamic> toDb({int? storeId}) => {
    'id': id,
    'comments_count': commentsCount,
    'created_at': createdAt,
    'image_medium': imageMedium,
    'store_id': storeId,
  };
}

class PopularStore {
  String name;

  PopularStore({required this.name});

  factory PopularStore.fromRawJson(String str) =>
      PopularStore.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PopularStore.fromJson(Map<String, dynamic> json) =>
      PopularStore(name: json["name"]);

  Map<String, dynamic> toJson() => {"name": name};
}

class PopularSeoSettings {
  String seoTitle;
  String seoDescription;
  String webUrl;

  PopularSeoSettings({
    required this.seoTitle,
    required this.seoDescription,
    required this.webUrl,
  });

  factory PopularSeoSettings.fromRawJson(String str) =>
      PopularSeoSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PopularSeoSettings.fromJson(Map<String, dynamic> json) =>
      PopularSeoSettings(
        seoTitle: json["seo_title"],
        seoDescription: json["seo_description"],
        webUrl: json["web_url"],
      );

  Map<String, dynamic> toJson() => {
    "seo_title": seoTitle,
    "seo_description": seoDescription,
    "web_url": webUrl,
  };
}

extension PopularDealX on PopularDeal {
  String get formattedCreatedAt {
    return DateFormatter.toDdMmmYyyy(createdAt);
  }
}
