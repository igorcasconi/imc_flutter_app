import 'package:hive/hive.dart';
import 'package:imc_flutter_app/models/imc_hive_model.dart';
import 'package:imc_flutter_app/shared/constants/imc_constants.dart';
import 'package:imc_flutter_app/shared/utils/imc.dart';

class ImcRepository {
  static late Box _box;

  ImcRepository._create();

  static Future<ImcRepository> load() async {
    if (Hive.isBoxOpen(ImcConstants.imcNode)) {
      _box = Hive.box(ImcConstants.imcNode);
    } else {
      _box = await Hive.openBox(ImcConstants.imcNode);
    }

    return ImcRepository._create();
  }

  save(ImcHiveModel imcInfo) {
    var imcData = IMC.getIMC(imcInfo.height, imcInfo.weight);

    imcInfo.imc = imcData;

    _box.add(imcInfo);
  }

  List<ImcHiveModel> loadIMC() {
    return _box.values.cast<ImcHiveModel>().toList();
  }
}
