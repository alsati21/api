import 'package:api/user.dart';

abstract class StateUser {}

class initial extends StateUser {}
class loeadedGetAllUsers extends StateUser
{
 final   List<User>getAllUser;
   loeadedGetAllUsers(this.getAllUser);
}
