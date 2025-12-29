import 'package:dartz/dartz.dart';
import 'package:parity_cube_project/core/error/failure.dart';
import 'package:parity_cube_project/features/data/model/top_model_main.dart';

abstract class TopRepository {
  Future<Either<Failure,TopModel>> topDeals(
      int page, int perPage);
}
