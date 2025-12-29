import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parity_cube_project/core/network/network_checker.dart';
import 'package:parity_cube_project/features/domain/usecases/top_deals_usecase.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_event.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_state.dart';

class TopDealBloc extends Bloc<TopDealEvent, TopDealState> {
  final NetworkChecker networkChecker;
  final TopDealsUsecase useCase;
  int page = 1;
  int perPage = 10;

  TopDealBloc(this.useCase, this.networkChecker)
    : super(TopDealState.initial()) {
    on<LoadTopDeals>(fetchTopDealData);
    on<RefreshTopDeals>(refreshTopDeals);
    on<AddTopDeals>(addNewTopDeals);
  }

  bool _isLoadingMore = false; // prevent duplicate calls

  fetchTopDealData(LoadTopDeals event, Emitter<TopDealState> emit) async {
    emit(state.copywith(topDealStatus: TopDealStatus.loading));
    final result = await useCase(event.page, event.perPage);
    // final connected = await networkChecker.checkNow();
    result.fold(
      (failure) => emit(
        state.copywith(
          topDealStatus: TopDealStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (topdealData) {
        return emit(
          state.copywith(
            topDealStatus: TopDealStatus.success,
            topDealsData: topdealData,
            page: event.page,
            perPage: event.perPage,
            // checkConnection: connected ? true : false,
          ),
        );
      },
    );
  }

  refreshTopDeals(RefreshTopDeals event, Emitter<TopDealState> emit) {
    page = 1;
    perPage = 10;
    add(LoadTopDeals(page, perPage));
  }

  addNewTopDeals(AddTopDeals event, Emitter<TopDealState> emit) {
    if (_isLoadingMore) return;
    if (state.topDealStatus != TopDealStatus.success) return;
    _isLoadingMore = true;
    add(LoadTopDeals(event.page, event.perPage));
    _isLoadingMore = false;
  }
}
