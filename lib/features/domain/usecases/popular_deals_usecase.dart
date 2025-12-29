import 'package:parity_cube_project/features/data/model/popular_model.dart';
import 'package:parity_cube_project/features/domain/repository/popular_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:parity_cube_project/core/error/failure.dart';

class PopularDealsUseCase {
  final PopularRepository repo;
  PopularDealsUseCase(this.repo);
  Future<Either<Failure, PopularModel>> call(int page, int perPage) {
    return repo.popularDeals(page, perPage);
  }
}
