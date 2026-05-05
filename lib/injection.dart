import 'package:api/web_services.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'bloc_user/bloc_add_user/cubit_new_user.dart';
import 'bloc_user/bloc_delete_user/cubit_delete_user.dart';
import 'bloc_user/bloc_detiles_user/cubit_user_detiles.dart';
import 'bloc_user/bloc_get_all_users/cubit_get_all_users.dart';
import 'my_repo.dart';

final getIt = GetIt.instance;

void initGitiIt() {
  getIt.registerLazySingleton<CubitUser>(() => CubitUser(getIt()));
  getIt.registerLazySingleton<CubitNewUser>(() => CubitNewUser(getIt()));
  getIt.registerLazySingleton<CubitDeleteUser>(() => CubitDeleteUser(getIt()));
  getIt.registerLazySingleton<CubitUserDetiles>(() => CubitUserDetiles(getIt()));
  getIt.registerLazySingleton<MyRepo>(() => MyRepo(getIt()));
  getIt.registerLazySingleton<WebServices>(() => WebServices(creatDio()));
}

Dio creatDio() {
  Dio dio = Dio();

  dio.interceptors.add(
    LogInterceptor(
      responseBody: true,
      error: true,
      responseHeader: false,
      request: true,
      requestBody: true,
    ),
  );
  return dio;
}