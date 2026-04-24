import 'package:api/user.dart';
import 'package:api/web_services.dart';

class MyRepo {
  final WebServices webServices;
  MyRepo(this.webServices);
  Future<List<User>> getAllUseres() async {
    var response = await webServices.getAllUsers();
    return response.map((e) => User.fromJson(e.toJson())).toList();
  }
}
