import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:dio/dio.dart';


class DioClient {
  final Dio dio;

  DioClient()
    : dio = Dio(
        BaseOptions(
          baseUrl: "http://stagingauth.desidime.com/v4/home",
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      ) {
    dio.options.headers['X-Desidime-Client'] =
        '08b4260e5585f282d1bd9d085e743fd9';
    dio.interceptors.add(PrettyDioLogger());
  }
}
