import 'package:api/bloc_user/state_user.dart';
import 'package:api/my_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CubitUser extends Cubit<StateUser> {
  final MyRepo myRepo;

  CubitUser(this.myRepo) : super(initial());

  void getAllUser() {
    myRepo.getAllUseres().then((userList) {
      emit(loeadedGetAllUsers(userList) as StateUser);
    });
  }
}
