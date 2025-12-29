class ApiConstants {
  static const baseUrl = "http://stagingauth.desidime.com/v4/home";

  static String top({required int page, required int perPage}) =>
      "$baseUrl/new?per_page=$perPage&page=$page&fields=id,created_at,created_at_in_millis,image_medium,comments_count,store{name}";

  static String popular({required int page, required int perPage}) =>
      "$baseUrl/discussed?per_page=$perPage&page=$page&fields=id,created_at,created_at_in_millis,image_medium,comments_count,store{name}";

  static String feature({required int page, required int perPage}) =>
      "$baseUrl/discussed?per_page=$perPage&page=$page&fields=id,created_at,created_at_in_millis,image_medium,comments_count,store{name}";
}
