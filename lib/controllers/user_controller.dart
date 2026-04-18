import '../data/services/user_serviceb4.dart';

class UserController {
  final UserService _service = UserService();

  getUser() => _service.getUser();
  updateUser(data) => _service.updateUser(data);
}
