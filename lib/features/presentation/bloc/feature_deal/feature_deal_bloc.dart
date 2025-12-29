import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parity_cube_project/features/domain/usecases/featured_deals_usecase.dart';
import 'package:parity_cube_project/features/presentation/bloc/feature_deal/feature_deal_event.dart';
import 'package:parity_cube_project/features/presentation/bloc/feature_deal/feature_deal_state.dart';

class FeaturedDealBloc extends Bloc<FeaturedDealEvent, FeaturedDealState> {
  final FeaturedDealsUseCase useCase;
  int page = 1;
  int perPage = 10;

  FeaturedDealBloc(this.useCase) : super(FeaturedDealState.initial()) {
    on<LoadFeaturedDeals>(fetchFeaturedDealData);
    on<RefreshFeaturedDeals>(refreshFeaturedDeals);
    on<AddFeaturedDeals>(addNewFeaturedDeals);
  }

  bool _isLoadingMore = false; 

  fetchFeaturedDealData(
    LoadFeaturedDeals event,
    Emitter<FeaturedDealState> emit,
  ) async {
    emit(state.copywith(featuredDealStatus: FeaturedDealStatus.loading));
    final result = await useCase(event.page, event.perPage);
// ${topdealData.deals[0].commentsCount}
    result.fold(
      (failure) => emit(
        state.copywith(
          featuredDealStatus: FeaturedDealStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (topdealData) {
       
        return emit(
          state.copywith(
            featuredDealStatus: FeaturedDealStatus.success,
            featuredDealsData: topdealData,
            page: event.page,
            perPage: event.perPage,
          ),
        );
      },
    );
  }

  refreshFeaturedDeals(RefreshFeaturedDeals event, Emitter<FeaturedDealState> emit) {
    page = 1;
    perPage = 10;
    add(LoadFeaturedDeals(page, perPage));
  }

  addNewFeaturedDeals(AddFeaturedDeals event, Emitter<FeaturedDealState> emit) {
    if (_isLoadingMore) return;
    if (state.featuredDealStatus != FeaturedDealStatus.success) return;
    _isLoadingMore = true;
    add(LoadFeaturedDeals(event.page, event.perPage));
    _isLoadingMore = false;
  }
}
