import 'dart:convert';

import 'package:parity_cube_project/common_Utils/date_formatter.dart';

class FeaturedModel {
  FeaturedSeoSettings seoSettings;
  List<FeaturedDeal> deals;

  FeaturedModel({required this.seoSettings, required this.deals});

  factory FeaturedModel.fromRawJson(String str) =>
      FeaturedModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FeaturedModel.fromJson(Map<String, dynamic> json) => FeaturedModel(
    seoSettings: FeaturedSeoSettings.fromJson(json["seo_settings"]),
    deals: List<FeaturedDeal>.from(
      json["deals"].map((x) => FeaturedDeal.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "seo_settings": seoSettings.toJson(),
    "deals": List<dynamic>.from(deals.map((x) => x.toDb())),
  };
}

class FeaturedDeal {
  int id;
  int commentsCount;
  String createdAt;
  String imageMedium;
  FeaturedStore? store;

  FeaturedDeal({
    required this.id,
    required this.commentsCount,
    required this.createdAt,
    required this.imageMedium,
    this.store,
  });

  factory FeaturedDeal.fromJson(Map<String, dynamic> json) => FeaturedDeal(
    id: json["id"],
    commentsCount: json["comments_count"],
    createdAt: json["created_at"],
    imageMedium: json["image_medium"],
    store: json["store"] != null ? FeaturedStore.fromJson(json["store"]) : null,
  );

  Map<String, dynamic> toDb({int? storeId}) => {
    'id': id,
    'comments_count': commentsCount,
    'created_at': createdAt,
    'image_medium': imageMedium,
    'store_id': storeId,
  };
}

class FeaturedStore {
  String name;

  FeaturedStore({required this.name});

  factory FeaturedStore.fromRawJson(String str) =>
      FeaturedStore.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FeaturedStore.fromJson(Map<String, dynamic> json) =>
      FeaturedStore(name: json["name"]);

  Map<String, dynamic> toJson() => {"name": name};
}

class FeaturedSeoSettings {
  String seoTitle;
  String seoDescription;
  String webUrl;

  FeaturedSeoSettings({
    required this.seoTitle,
    required this.seoDescription,
    required this.webUrl,
  });

  factory FeaturedSeoSettings.fromRawJson(String str) =>
      FeaturedSeoSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FeaturedSeoSettings.fromJson(Map<String, dynamic> json) =>
      FeaturedSeoSettings(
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

extension FeaturedDealX on FeaturedDeal {
  String get formattedCreatedAt {
    return DateFormatter.toDdMmmYyyy(createdAt);
  }
}
