import 'package:parity_cube_project/features/data/model/popular_model.dart';

enum PopularDealStatus { initial, loading, success, error }

class PopularDealState {
  final PopularDealStatus popularDealStatus;
  final String? errorMessage;
  final PopularModel? popularDealsData;
  final List<PopularDeal>? populardealList;
  final int? page;
  final int? perPage;
  final bool? checkConnection;

  PopularDealState._({
    this.page,
    this.perPage,
    this.errorMessage,
    required this.popularDealStatus,
    this.popularDealsData,
    this.populardealList,
    this.checkConnection
  });
  factory PopularDealState.initial() {
    return PopularDealState._(popularDealStatus: PopularDealStatus.initial);
  }

  PopularDealState copywith({
    PopularDealStatus? popularDealStatus,
    PopularModel? popularDealsData,
    String? errorMessage,
    int? page,
    int? perPage,
    List<PopularDeal>? populardealList,
    bool? checkConnection
  }) {
    return PopularDealState._(
      popularDealStatus: popularDealStatus ?? this.popularDealStatus,
      popularDealsData: popularDealsData ?? this.popularDealsData,
      errorMessage: errorMessage ?? this.errorMessage,
      page: page ?? this.page,
      perPage: perPage ?? this.perPage,
      populardealList: populardealList ?? this.populardealList,
      checkConnection: checkConnection ?? this.checkConnection
    );
  }
}
