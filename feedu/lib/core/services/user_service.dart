import 'package:feedu/core/common/models/user_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UserService {
  UserModel? _user;

  set setUser(UserModel? user) => _user = user;
  UserModel? get getUser => _user;


  bool get isInstructor => _user?.role == 'instructor';
  bool get isStudent => _user?.role == 'student';
}
