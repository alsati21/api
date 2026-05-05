import 'package:api/api_result.dart';
import 'package:api/bloc_user/bloc_delete_user/state_delete_user.dart';
import 'package:api/my_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../network_exceptions.dart';

class CubitDeleteUser extends Cubit<StateUser<dynamic>> {
  CubitDeleteUser(this.myRepo) : super(Intial());
  final MyRepo myRepo;

  void deleteUser(int id, String token) async {
    emit(Loading());
    var data = await myRepo.deleteUser(id, token);
    data.when(
      success: (dynamic response) {
        emit(StateUser.success(response));
      },
      failure: (NetworkExceptions networkExceptions) {
        emit(StateUser.error(networkExceptions));
      },
    );
  }
}
