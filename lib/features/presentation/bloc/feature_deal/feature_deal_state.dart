import 'package:parity_cube_project/features/data/model/featured_model.dart';

enum FeaturedDealStatus { initial, loading, success, error }

class FeaturedDealState {
  final FeaturedDealStatus featuredDealStatus;
  final String? errorMessage;
  final FeaturedModel? featuredDealsData;
  final List<FeaturedDeal>? dealList;
  final int? page;
  final int? perPage;

  FeaturedDealState._({
    this.page,
    this.perPage,
    this.errorMessage,
    required this.featuredDealStatus,
    this.featuredDealsData,
    this.dealList,
  });
  factory FeaturedDealState.initial() {
    return FeaturedDealState._(featuredDealStatus: FeaturedDealStatus.initial);
  }

  FeaturedDealState copywith({
    FeaturedDealStatus? featuredDealStatus,
    FeaturedModel? featuredDealsData,
    String? errorMessage,
    int? page,
    int? perPage,
    List<FeaturedDeal>? dealList,
  }) {
    return FeaturedDealState._(
      featuredDealStatus: featuredDealStatus ?? this.featuredDealStatus,
      featuredDealsData: featuredDealsData ?? this.featuredDealsData,
      errorMessage: errorMessage ?? this.errorMessage,
      page: page ?? this.page,
      perPage: perPage ?? this.perPage,
      dealList: dealList ?? this.dealList,
    );
  }
}
