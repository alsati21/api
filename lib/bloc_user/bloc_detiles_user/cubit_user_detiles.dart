import 'package:api/api_result.dart';
import 'package:api/bloc_user/bloc_detiles_user/state_user_detiles.dart';
import 'package:api/my_repo.dart';
import 'package:api/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../network_exceptions.dart';

class CubitUserDetiles extends Cubit<StateUser<User>> {
  final MyRepo myRepo;

  CubitUserDetiles(this.myRepo) : super(Intial());

  void getSingleUser(int id) async {
    emit(Loading());
    var data = await myRepo.getSingleUseres(id);
    data.when(
      success: (User user) {
        emit(StateUser.success(user));
      },
      failure: (NetworkExceptions networkExceptions) {
        emit(StateUser.error(networkExceptions));
      },
    );
  }
}
