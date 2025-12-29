import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:parity_cube_project/core/error/failure.dart';
import 'package:parity_cube_project/core/error/server_failure.dart';
import 'package:parity_cube_project/core/network/network_checker.dart';
import 'package:parity_cube_project/features/data/datasource/popular_datasource/popular_local_datasource.dart';
import 'package:parity_cube_project/features/data/datasource/popular_datasource/popular_remote_datasource.dart';
import 'package:parity_cube_project/features/data/model/popular_model.dart';
import 'package:parity_cube_project/features/domain/repository/popular_repository.dart';

class PopularRepositoryImpl implements PopularRepository {
  final PopularRemoteDatasource remote;
  final PopularLocalDataSource local;
  final NetworkChecker network;

  PopularRepositoryImpl(this.remote, this.local, this.network);

  @override
  Future<Either<Failure, PopularModel>> popularDeals(
    int page,
    int perPage,
  ) async {
    try {
      if (await NetworkChecker().checkNow()) {
        if (kDebugMode) {
          print("the network is connected or not ==>>> ");
        }
        await local.deleteAllFeatureDataFromTable();
        final model = await remote.featuredDeals(page, perPage);
        await local.cachePopularDealModel(model);
        if (model.deals.isEmpty) {
          return Left(UnknownFailure("Data Not Available"));
        } else {
          return Right(model);
        }
      } else {
        try {
          final cached = await local.getPopularCachedDeals();
          if (kDebugMode) {
            print("the network is not connected or not $cached");
          }
          return Right(cached);
        } catch (e) {
          return Left(UnknownFailure('No internet and no cached data'));
        }
      }
    } on Serverexceptions catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (_) {
      return Left(UnknownFailure('Something went wrong papas'));
    }
  }
}
