import 'package:api/api_result.dart';
import 'package:api/bloc_user/bloc_get_all_users/state_get_all_users.dart';
import 'package:api/my_repo.dart';
import 'package:api/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../network_exceptions.dart';

class CubitUser extends Cubit<StateUser<List<User>>> {
  final MyRepo myRepo;

  CubitUser(this.myRepo) : super(Intial());

  void getAllUser() async {
    emit(Loading());
    var data = await myRepo.getAllUseres();
    data.when(
      success: (List<User> AllUser) {
        emit(StateUser.success(AllUser));
      },
      failure: (NetworkExceptions networkExceptions) {
        emit(StateUser.error(networkExceptions));
      },
    );
  }
}
