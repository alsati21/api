import 'package:api/api_result.dart';
import 'package:api/bloc_user/bloc_add_user/state_new_user.dart';
import 'package:api/bloc_user/bloc_get_all_users/state_get_all_users.dart' hide StateUser, Intial, Loading;
import 'package:api/my_repo.dart';
import 'package:api/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../network_exceptions.dart';

class CubitNewUser extends Cubit<StateUser<User>> {
  CubitNewUser(this.myRepo) : super(Intial());
  MyRepo myRepo;

  void addUser(User newUser, String token) async {
    emit(Loading());
    var response = await myRepo.postUser(newUser, token);

    response.when(success: (User newser)
    {
      emit(StateUser.success(newser));
    },
        failure: (NetworkExceptions networkExceptions)
        {
          emit(StateUser.error(networkExceptions));
    });

  }
  }

