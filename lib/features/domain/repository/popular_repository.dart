import 'package:dartz/dartz.dart';
import 'package:parity_cube_project/core/error/failure.dart';
import 'package:parity_cube_project/features/data/model/popular_model.dart';

abstract class PopularRepository {
  Future<Either<Failure, PopularModel>> popularDeals(int page, int perPage);
}
