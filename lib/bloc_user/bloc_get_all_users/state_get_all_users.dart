
import 'package:api/network_exceptions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'state_get_all_users.freezed.dart';

@freezed
class StateUser<T> with _$StateUser<T> {
  factory StateUser.intial() = Intial<T>;
  factory StateUser.loading() = Loading<T>;
  factory StateUser.success(T data) = Success<T>;
  factory StateUser.error(NetworkExceptions networkException) = Error<T>;
}