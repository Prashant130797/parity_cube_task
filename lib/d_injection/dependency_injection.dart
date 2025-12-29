import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:parity_cube_project/core/database/app_database.dart';
import 'package:parity_cube_project/core/network/dioClient.dart';
import 'package:parity_cube_project/core/network/network_checker.dart';
import 'package:parity_cube_project/features/data/datasource/feature_datasource/featured_local_datasource.dart';
import 'package:parity_cube_project/features/data/datasource/feature_datasource/featured_remote_datasource.dart';
import 'package:parity_cube_project/features/data/datasource/popular_datasource/popular_local_datasource.dart';
import 'package:parity_cube_project/features/data/datasource/popular_datasource/popular_remote_datasource.dart';
import 'package:parity_cube_project/features/data/datasource/top_datasource/top_local_datasource.dart';
import 'package:parity_cube_project/features/data/datasource/top_datasource/top_remote_datasource.dart';
import 'package:parity_cube_project/features/data/repository_impl/feature_repository_impl.dart';
import 'package:parity_cube_project/features/data/repository_impl/popular_repository_impl.dart';
import 'package:parity_cube_project/features/data/repository_impl/top_repository_impl.dart';
import 'package:parity_cube_project/features/domain/repository/featured_repository.dart';
import 'package:parity_cube_project/features/domain/repository/popular_repository.dart';
import 'package:parity_cube_project/features/domain/repository/top_respository.dart';
import 'package:parity_cube_project/features/domain/usecases/featured_deals_usecase.dart';
import 'package:parity_cube_project/features/domain/usecases/popular_deals_usecase.dart';
import 'package:parity_cube_project/features/domain/usecases/top_deals_usecase.dart';
import 'package:parity_cube_project/features/presentation/bloc/feature_deal/feature_deal_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/popular_deal/popular_deal_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_bloc.dart';

final GetIt getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<Dio>(() => getIt<DioClient>().dio);
  getIt.registerLazySingleton(() => NetworkChecker());
  getIt.registerLazySingleton(() => AppDatabase());

  //For Navigation
  getIt.registerFactory(() => NavigationBloc());

  //  This is for Top Deals
  getIt.registerFactory(() => TopDealBloc(getIt(), getIt()));
  getIt.registerLazySingleton(() => TopDealsUsecase(getIt()));
  getIt.registerLazySingleton<TopRepository>(
    () => TopRepositoryImpl(getIt(), getIt(), getIt()),
  );
  getIt.registerLazySingleton(() => TopRemoteDatasource(getIt()));
  getIt.registerLazySingleton(() => TopLocalDataSource(getIt()));

  // This is for Featured Deals
  getIt.registerFactory(() => FeaturedDealBloc(getIt()));
  getIt.registerLazySingleton(() => FeaturedDealsUseCase(getIt()));
  getIt.registerLazySingleton<FeaturedRepository>(
    () => FeaturedRepositoryImpl(getIt(), getIt(), getIt()),
  );
  getIt.registerLazySingleton(() => FeaturedRemoteDatasource(getIt()));
  getIt.registerLazySingleton(() => FeaturedLocalDataSource(getIt()));

  // This is for Popular Deals
  getIt.registerFactory(() => PopularDealBloc(getIt(), getIt()));
  getIt.registerLazySingleton(() => PopularDealsUseCase(getIt()));
  getIt.registerLazySingleton<PopularRepository>(
    () => PopularRepositoryImpl(getIt(), getIt(), getIt()),
  );
  getIt.registerLazySingleton(() => PopularRemoteDatasource(getIt()));
  getIt.registerLazySingleton(() => PopularLocalDataSource(getIt()));
}
