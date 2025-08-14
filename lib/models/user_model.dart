import 'package:flutter/material.dart';

class User {
  final String _id = UniqueKey().toString();
  double _height = 0.0;
  double _weight = 0.0;
  String _imc = '';

  User(this._height, this._weight);

  String get id => _id;

  double get height => _height;

  double get weight => _weight;

  String get imc => _imc;

  set height(double height) {
    _height = height;
  }

  set weight(double weight) {
    _weight = weight;
  }

  set imc(String imc) {
    _imc = imc;
  }
}
