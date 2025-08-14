import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imc_flutter_app/models/user_model.dart';
import 'package:imc_flutter_app/repositories/imc_repository.dart';
import 'package:imc_flutter_app/shared/widgets/add_information_modal.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ImcRepository imcRepository = ImcRepository();

  var heightController = TextEditingController(text: '');
  var weightController = TextEditingController(text: '');
  var imcListData = <User>[];

  void updateState() async {
    imcListData = await imcRepository.listIMCS();
    setState(() {});
  }

  void handleSubmitInformation() async {
    if (heightController.text.isEmpty || weightController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Os dois campos precisam ser preenchidos!')),
      );
      return;
    }

    var user = User(
      double.parse(heightController.text),
      double.parse(weightController.text),
    );

    await imcRepository.addIMC(user);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('IMC Calculado com sucesso!')));
    updateState();
  }

  void handleAddButton() {
    heightController.text = '';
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
      ),
      body: Container(
        margin: EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: ListView.builder(
          itemCount: imcListData.length,
          itemBuilder: (BuildContext buildContext, int index) {
            var imc = imcListData[index];
            return ListTile(
              title: Text(
                imc.imc,
                style: TextStyle(fontWeight: FontWeight.bold),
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
