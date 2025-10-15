import 'package:anti_radar/features/map/data/repo/map_repo_impl.dart';
import 'package:anti_radar/features/map/domain/usecase/radars/radars_use_case.dart';
import 'package:anti_radar/features/map/domain/usecase/radars_by_id/radars_id_use_case.dart';
import 'package:anti_radar/features/map/domain/usecase/radars_location_inside_screen/radars_location_inside_screen_use_case.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars/radars_bloc.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars_by_id/radars_id_bloc.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars_location_inside_location/radars_location_inside_screen_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/map/data/data_source/map_remote_data_source/map_remote_data_source.dart';
import '../../features/map/data/data_source/map_remote_data_source_impl/map_remote_data_source_impl.dart';
import '../../features/map/domain/repository/map_repository.dart';

final sl = GetIt.instance;

Future<void> setup() async {
  sl.registerLazySingleton(() => Dio());

  /// REMOTE DATA SOURCE
  sl.registerLazySingleton<MapRemoteDataSource>(
    () => MapRemoteDataSourceImpl(),
  );

  /// REPOSITORY
  sl.registerLazySingleton<MapRepository>(() => MapRepoImpl(sl()));

  /// USE CASE
  sl.registerLazySingleton(() => RadarsUseCase(sl()));
  sl.registerLazySingleton(() => RadarsLocationInsideScreenUseCase(sl()));
  sl.registerLazySingleton(() => RadarsIdUseCase(sl()));

  /// BLOC
  sl.registerLazySingleton(() => RadarsBloc(sl()));
  sl.registerLazySingleton(() => RadarsLocationInsideScreenBloc(sl()));
  sl.registerLazySingleton(() => RadarsIdBloc(sl()));
}
