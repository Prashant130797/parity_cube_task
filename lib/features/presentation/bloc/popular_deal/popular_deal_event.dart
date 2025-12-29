abstract class PopularDealEvent {}

class LoadPopularDeals extends PopularDealEvent {
  final int page;
  final int perPage;
  LoadPopularDeals(this.page, this.perPage);
}

class RefreshPopularDeals extends PopularDealEvent {}

class AddPopularDeals extends PopularDealEvent {
  final int page;
  final int perPage;
  AddPopularDeals(this.page, this.perPage);
}

