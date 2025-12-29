import 'package:dartz/dartz.dart';
import 'package:parity_cube_project/core/error/failure.dart';
import 'package:parity_cube_project/features/data/model/featured_model.dart';
import 'package:parity_cube_project/features/domain/repository/featured_repository.dart';

class FeaturedDealsUseCase {
  final FeaturedRepository repo;
  FeaturedDealsUseCase(this.repo);

  Future<Either<Failure, FeaturedModel>> call(int page, int perPage) {
    return repo.featuredDeals(page, perPage);
  }
}
