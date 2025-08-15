import 'package:hive/hive.dart';

part 'user_hive_model.g.dart';

@HiveType(typeId: 1)
class UserHiveModel extends HiveObject {
  @HiveField(0)
  double height = 0.0;

  @HiveField(1)
  String name = '';

  UserHiveModel();

  UserHiveModel.create(this.height, this.name);
}
