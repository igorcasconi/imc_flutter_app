import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:imc_flutter_app/models/imc_hive_model.dart';
import 'package:imc_flutter_app/models/user_hive_model.dart';
import 'package:imc_flutter_app/my_app.dart';
import 'package:imc_flutter_app/shared/constants/user_constants.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var documentsDirectory = await path_provider
      .getApplicationDocumentsDirectory();

  Hive.init(documentsDirectory.path);

  Hive.registerAdapter(UserHiveModelAdapter());
  Hive.registerAdapter(ImcHiveModelAdapter());

  await Hive.openBox(UserConstants.userNode);
  runApp(const MyApp());
}
