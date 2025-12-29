abstract class FeaturedDealEvent {}

class LoadFeaturedDeals extends FeaturedDealEvent {
  final int page;
  final int perPage;
  LoadFeaturedDeals(this.page, this.perPage);
}

class RefreshFeaturedDeals extends FeaturedDealEvent {}

class AddFeaturedDeals extends FeaturedDealEvent {
  final int page;
  final int perPage;
  AddFeaturedDeals(this.page , this.perPage);
}
