import 'package:dio/dio.dart';
import 'package:parity_cube_project/core/constants/api_constants.dart';
import 'package:parity_cube_project/core/error/server_failure.dart';
import 'package:parity_cube_project/features/data/model/popular_model.dart';

class PopularRemoteDatasource {
  final Dio dio;
  PopularRemoteDatasource(this.dio);

  Future<PopularModel> featuredDeals(int page, int perPage) async {
    try {
      final response = await dio.get(
        ApiConstants.popular(page: page, perPage: perPage),
      );
      if (response.statusCode == 200) {
        return PopularModel.fromJson(response.data);
      } else {
        throw Serverexceptions('Server Error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw NetworkException(handleDioError(e));
    }
  }

  String handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection Timeout';
      case DioExceptionType.sendTimeout:
        return 'Send Timeout';
      case DioExceptionType.receiveTimeout:
        return 'Receive Timeout';
      case DioExceptionType.badResponse:
        return 'Bad Response: ${e.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request Cancelled';
      case DioExceptionType.unknown:
      default:
        return 'No Internet Connection';
    }
  }
}
