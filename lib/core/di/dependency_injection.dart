import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../../features/sof_user_reputation/data/repos/sof_user_reputation_repo.dart';
import '../../features/sof_user_reputation/logic/cubit/sof_user_reputation_cubit.dart';
import '../../features/sof_users/data/repos/sof_users_repo.dart';
import '../../features/sof_users/logic/cubit/sof_users_cubit.dart';
import '../networking/api_service.dart';
import '../networking/dio_factory.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Dio & ApiService
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));

  // Sof Users
  getIt.registerLazySingleton<SofUsersRepo>(() => SofUsersRepo(getIt()));
  getIt.registerFactory<SofUsersCubit>(() => SofUsersCubit(getIt()));

  // Sof User Reputation
  getIt.registerLazySingleton<SofUserReputationRepo>(
    () => SofUserReputationRepo(getIt()),
  );
  getIt.registerFactory<SofUserReputationCubit>(
    () => SofUserReputationCubit(getIt()),
  );
}
