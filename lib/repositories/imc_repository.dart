import 'package:imc_flutter_app/models/user_model.dart';
import 'package:imc_flutter_app/shared/utils/imc.dart';

class ImcRepository {
  final List<User> _imcsUser = [];

  Future<void> addIMC(User user) async {
    var imc = IMC.getIMC(user.height, user.weight);

    user.imc = imc;

    await Future.delayed(const Duration(milliseconds: 100));
    _imcsUser.add(user);
  }

  Future<List<User>> listIMCS() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _imcsUser;
  }
}
