import 'package:api/bloc_user/cubit_user.dart';
import 'package:api/my_repo.dart';
import 'package:api/web_services.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void initGitiIt() {
  getIt.registerLazySingleton<CubitUser>(() => CubitUser(getIt()));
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
