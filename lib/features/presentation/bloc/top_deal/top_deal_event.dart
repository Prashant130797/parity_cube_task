abstract class TopDealEvent {}

class LoadTopDeals extends TopDealEvent {
  final int page;
  final int perPage;
  LoadTopDeals(this.page, this.perPage);
}

class RefreshTopDeals extends TopDealEvent {}

class AddTopDeals extends TopDealEvent {
  final int page;
  final int perPage;
  AddTopDeals(this.page, this.perPage);
}

