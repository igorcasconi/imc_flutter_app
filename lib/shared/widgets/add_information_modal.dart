import 'package:flutter/material.dart';

class AddInformationModal {
  final BuildContext _context;
  final TextEditingController _heightController;
  final TextEditingController _weightController;
  final VoidCallback submit;

  AddInformationModal(
    this._context,
    this._heightController,
    this._weightController,
    this.submit,
  );

  Future<void> showInformationModal() async {
    return showDialog(
      context: _context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Adicionar Altura/Peso'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _heightController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Altura',
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Peso',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(_context);
              },
              child: Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                submit();
                Navigator.pop(_context);
              },
              child: Text('Adicionar'),
            ),
          ],
        );
      },
    );
  }
}
