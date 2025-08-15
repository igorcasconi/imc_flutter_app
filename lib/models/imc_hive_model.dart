import 'package:hive/hive.dart';

part 'imc_hive_model.g.dart';

@HiveType(typeId: 2)
class ImcHiveModel extends HiveObject {
  @HiveField(0)
  double height = 0.0;

  @HiveField(1)
  double weight = 0.0;

  @HiveField(2)
  String imc = '';

  @HiveField(3)
  String name = '';

  ImcHiveModel();

  ImcHiveModel.create(this.height, this.weight, this.name);
}
