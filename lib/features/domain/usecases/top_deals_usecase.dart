import 'package:dartz/dartz.dart';
import 'package:parity_cube_project/core/error/failure.dart';
import 'package:parity_cube_project/features/data/model/top_model_main.dart';
import 'package:parity_cube_project/features/domain/repository/top_respository.dart';

class TopDealsUsecase {
  final TopRepository repo;
  TopDealsUsecase(this.repo);

  Future<Either<Failure, TopModel>> call(int page, int perPage) {
    return repo.topDeals(page, perPage);
  }
}
