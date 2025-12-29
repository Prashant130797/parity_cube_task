import 'package:dartz/dartz.dart';
import 'package:parity_cube_project/core/error/failure.dart';
import 'package:parity_cube_project/features/data/model/featured_model.dart';

abstract class FeaturedRepository {
  Future<Either<Failure,FeaturedModel>> featuredDeals(
      int page, int perPage);
}
