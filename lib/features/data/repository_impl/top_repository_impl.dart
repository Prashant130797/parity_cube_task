import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:parity_cube_project/core/error/failure.dart';
import 'package:parity_cube_project/core/error/server_failure.dart';
import 'package:parity_cube_project/core/network/network_checker.dart';
import 'package:parity_cube_project/features/data/datasource/top_datasource/top_local_datasource.dart';
import 'package:parity_cube_project/features/data/datasource/top_datasource/top_remote_datasource.dart';
import 'package:parity_cube_project/features/data/model/top_model_main.dart';
import 'package:parity_cube_project/features/domain/repository/top_respository.dart';

class TopRepositoryImpl implements TopRepository {
  final TopRemoteDatasource remote;
  final TopLocalDataSource local;
  final NetworkChecker network;

  TopRepositoryImpl(this.remote, this.local, this.network);

  @override
  Future<Either<Failure, TopModel>> topDeals(int page, int perPage) async {
    try {
      // final model = await remote.topDeals(page, perPage);
      // await local.cacheDealModel(model);
      // return Right(model);
      if (await NetworkChecker().checkNow()) {
        if (kDebugMode) {
          print("the network is connected");
        }
        await local.deleteAllFromTable();
        final model = await remote.topDeals(page, perPage);

        await local.cacheDealModel(model);
        if (model.deals.isEmpty) {
          return Left(UnknownFailure("Data Not Available"));
        } else {
          return Right(model);
        }
      } else {
        try {
          final cached = await local.getCachedDeals();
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
      return Left(UnknownFailure('Something went wrong'));
    }
  }
}
