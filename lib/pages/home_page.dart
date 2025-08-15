import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imc_flutter_app/models/imc_hive_model.dart';
import 'package:imc_flutter_app/pages/settings_page.dart';
import 'package:imc_flutter_app/repositories/imc_repository.dart';
import 'package:imc_flutter_app/repositories/user_repository.dart';
import 'package:imc_flutter_app/shared/widgets/add_information_modal.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late UserRepository userRepository;
  late ImcRepository imcRepository;

  var heightController = TextEditingController(text: '');
  var weightController = TextEditingController(text: '');
  String userName = '';
  var _imcListData = <ImcHiveModel>[];

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    userRepository = await UserRepository.load();
    imcRepository = await ImcRepository.load();
    var userData = userRepository.loadUserData();

    userName = userData.name;
    heightController.text = userData.height.round().toString();
    setState(() {});
  }

  void updateState() async {
    _imcListData = imcRepository.loadIMC();
    setState(() {});
  }

  void handleSubmitInformation() async {
    if (heightController.text.isEmpty || weightController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Os dois campos precisam ser preenchidos!')),
      );
      return;
    }

    var user = ImcHiveModel.create(
      double.parse(heightController.text),
      double.parse(weightController.text),
      userName,
    );

    await imcRepository.save(user);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('IMC Calculado com sucesso!')));
    updateState();
  }

  void handleAddButton() {
    weightController.text = '';

    AddInformationModal(
      context,
      heightController,
      weightController,
      handleSubmitInformation,
    ).showInformationModal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text('Calcule IMC', style: GoogleFonts.montserrat()),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              UserAccountsDrawerHeader(
                accountName: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: Text(userName),
                ),
                accountEmail: Text(''),
                currentAccountPicture: Container(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Icon(Icons.person, size: 50),
                ),
                currentAccountPictureSize: Size(60, 60),
              ),
              ListTile(
                title: Text('Configurações'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          SettingsPage(onUserUpdated: getUserData),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: ListView.builder(
          itemCount: _imcListData.length,
          itemBuilder: (BuildContext buildContext, int index) {
            var imc = _imcListData[index];
            return ListTile(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(imc.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(imc.imc, style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Altura: ${imc.height.toInt()}cm'),
                  Text('Peso: ${imc.weight.toInt()}kg'),
                  Divider(),
                ],
              ),
              textColor: Colors.black,
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          handleAddButton();
        },
      ),
    );
  }
}
