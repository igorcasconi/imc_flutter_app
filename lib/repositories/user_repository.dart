import 'package:hive/hive.dart';
import 'package:imc_flutter_app/models/user_hive_model.dart';
import 'package:imc_flutter_app/shared/constants/user_constants.dart';

class UserRepository {
  static late Box _box;

  UserRepository._create();

  static Future<UserRepository> load() async {
    if (Hive.isBoxOpen(UserConstants.userNode)) {
      _box = Hive.box(UserConstants.userNode);
    } else {
      _box = await Hive.openBox(UserConstants.userNode);
    }

    return UserRepository._create();
  }

  save(UserHiveModel user) {
    _box.put(UserConstants.userNode, user);
  }

  UserHiveModel loadUserData() {
    var userData = _box.get(UserConstants.userNode);
    return userData;
  }
}
