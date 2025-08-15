import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imc_flutter_app/models/user_hive_model.dart';
import 'package:imc_flutter_app/repositories/user_repository.dart';

class SettingsPage extends StatefulWidget {
  final VoidCallback onUserUpdated;

  const SettingsPage({super.key, required this.onUserUpdated});

  @override
  State<StatefulWidget> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late UserRepository userRepository;
  var heightController = TextEditingController(text: '');
  var nameController = TextEditingController(text: '');

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    userRepository = await UserRepository.load();
    var userData = userRepository.loadUserData();

    nameController.text = userData.name;
    heightController.text = userData.height.round().toString();
  }

  void handleSaveInformation() async {
    await userRepository.save(
      UserHiveModel.create(
        double.parse(heightController.text),
        nameController.text,
      ),
    );

    widget.onUserUpdated();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text('Configurações', style: GoogleFonts.montserrat()),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nome',
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Altura (cm)',
              ),
            ),
            SizedBox(height: 10),
            FilledButton(
              onPressed: () {
                handleSaveInformation();
              },
              child: Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
