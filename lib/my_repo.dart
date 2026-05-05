import 'package:api/api_result.dart';
import 'package:api/network_exceptions.dart';
import 'package:api/user.dart';
import 'package:api/web_services.dart';

class MyRepo {
  final WebServices webServices;

  MyRepo(this.webServices);

  String _bearerToken(String token) {
    if (token.isEmpty) return token;
    return token.startsWith('Bearer ') ? token : 'Bearer $token';
  }

  Future<ApiResult<List<User>>> getAllUseres() async {
    try {
      var response = await webServices.getAllUsers();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(NetworkExceptions.getDioException(error));
    }
    // var response = await webServices.getAllUsers();
    // return response;
  }

  Future<ApiResult<User>> getSingleUseres(int id) async {
    try {
      var response = await webServices.getSingleUsers(id);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(NetworkExceptions.getDioException(error));
    }
  }

  Future<ApiResult<User>> postUser(User newUser, String token) async {
    try {
      var response = await webServices.postUser(newUser, _bearerToken(token));
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(NetworkExceptions.getDioException(error));
    }
    // var response = await webServices.postUser(newUser, token);
    // return response;
  }

  Future<ApiResult<dynamic>> deleteUser(int id, String token) async {
    try {
      var response = await webServices.deleteUser(id, _bearerToken(token));
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(NetworkExceptions.getDioException(error));
    }
  }
}
