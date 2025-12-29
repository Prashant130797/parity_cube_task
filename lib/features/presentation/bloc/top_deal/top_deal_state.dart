import 'package:parity_cube_project/features/data/model/top_model_main.dart';

enum TopDealStatus { initial, loading, success, error }

class TopDealState {
  final TopDealStatus topDealStatus;
  final String? errorMessage;
  final TopModel? topDealsData;
  final List<Deal>? dealList;
  final int? page;
  final int? perPage;
  final bool? checkConnection;

  TopDealState._({
    this.page,
    this.perPage,
    this.errorMessage,
    required this.topDealStatus,
    this.topDealsData,
    this.dealList,
    this.checkConnection
  });
  factory TopDealState.initial() {
    return TopDealState._(topDealStatus: TopDealStatus.initial);
  }

  TopDealState copywith({
    TopDealStatus? topDealStatus,
    TopModel? topDealsData,
    String? errorMessage,
    int? page,
    int? perPage,
    List<Deal>? dealList,
    bool? checkConnection
  }) {
    return TopDealState._(
      topDealStatus: topDealStatus ?? this.topDealStatus,
      topDealsData: topDealsData ?? this.topDealsData,
      errorMessage: errorMessage ?? this.errorMessage,
      page: page ?? this.page,
      perPage: perPage ?? this.perPage,
      dealList: dealList ?? this.dealList,
      checkConnection: checkConnection ?? this.checkConnection
    );
  }
}
