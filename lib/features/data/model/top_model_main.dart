import 'dart:convert';

import 'package:parity_cube_project/common_Utils/date_formatter.dart';

class TopModel {
  SeoSettings seoSettings;
  List<Deal> deals;

  TopModel({required this.seoSettings, required this.deals});

  factory TopModel.fromRawJson(String str) =>
      TopModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TopModel.fromJson(Map<String, dynamic> json) => TopModel(
    seoSettings: SeoSettings.fromJson(json["seo_settings"]),
    deals: List<Deal>.from(json["deals"].map((x) => Deal.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "seo_settings": seoSettings.toJson(),
    "deals": List<dynamic>.from(deals.map((x) => x.toDb())),
  };
}

class Deal {
  int id;
  int commentsCount;
  String createdAt;
  String imageMedium;
  Store? store; 

  Deal({
    required this.id,
    required this.commentsCount,
    required this.createdAt,
    required this.imageMedium,
    this.store,
  });

  factory Deal.fromJson(Map<String, dynamic> json) => Deal(
    id: json["id"],
    commentsCount: json["comments_count"],
    createdAt: json["created_at"],
    imageMedium: json["image_medium"],
    store: json["store"] != null ? Store.fromJson(json["store"]) : null,
  );

  Map<String, dynamic> toDb({int? storeId}) => {
    'id': id,
    'comments_count': commentsCount,
    'created_at': createdAt,
    'image_medium': imageMedium,
    'store_id': storeId,
  };
}

class Store {
  String name;

  Store({required this.name});

  factory Store.fromRawJson(String str) => Store.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Store.fromJson(Map<String, dynamic> json) =>
      Store(name: json["name"]);

  Map<String, dynamic> toJson() => {"name": name};
}

class SeoSettings {
  String seoTitle;
  String seoDescription;
  String webUrl;

  SeoSettings({
    required this.seoTitle,
    required this.seoDescription,
    required this.webUrl,
  });

  factory SeoSettings.fromRawJson(String str) =>
      SeoSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SeoSettings.fromJson(Map<String, dynamic> json) => SeoSettings(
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

extension DealX on Deal {
  String get formattedCreatedAt {
    return DateFormatter.toDdMmmYyyy(createdAt);
  }
}