import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parity_cube_project/core/network/network_checker.dart';
import 'package:parity_cube_project/features/domain/usecases/popular_deals_usecase.dart';
import 'package:parity_cube_project/features/presentation/bloc/popular_deal/popular_deal_event.dart';
import 'package:parity_cube_project/features/presentation/bloc/popular_deal/popular_deal_state.dart';

class PopularDealBloc extends Bloc<PopularDealEvent, PopularDealState> {
  final NetworkChecker networkChecker;
  final PopularDealsUseCase useCase;
  int page = 1;
  int perPage = 10;

  PopularDealBloc(this.useCase, this.networkChecker)
    : super(PopularDealState.initial()) {
    on<LoadPopularDeals>(fetchTopDealData);
    on<RefreshPopularDeals>(refreshTopDeals);
    on<AddPopularDeals>(addNewTopDeals);
  }

  bool _isLoadingMore = false; // prevent duplicate calls

  fetchTopDealData(
    LoadPopularDeals event,
    Emitter<PopularDealState> emit,
  ) async {
    emit(state.copywith(popularDealStatus: PopularDealStatus.loading));
    final result = await useCase(event.page, event.perPage);
    // final connected = await networkChecker.checkNow();

    result.fold(
      (failure) => emit(
        state.copywith(
          popularDealStatus: PopularDealStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (topdealData) {
        return emit(
          state.copywith(
            popularDealStatus: PopularDealStatus.success,
            popularDealsData: topdealData,
            page: event.page,
            perPage: event.perPage,
            // checkConnection: connected ? true : false,
          ),
        );
      },
    );
  }

  refreshTopDeals(RefreshPopularDeals event, Emitter<PopularDealState> emit) {
    page = 1;
    perPage = 10;
    add(LoadPopularDeals(page, perPage));
  }

  addNewTopDeals(AddPopularDeals event, Emitter<PopularDealState> emit) {
    if (_isLoadingMore) return;
    if (state.popularDealStatus != PopularDealStatus.success) return;
    _isLoadingMore = true;
    add(LoadPopularDeals(event.page, event.perPage));
    _isLoadingMore = false;
  }
}
