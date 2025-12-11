import 'dart:convert';
import 'dart:io';

import 'package:console_imc/class/person.dart';
import 'package:console_imc/class/bmi.dart';

void app() {
  Person p1 = Person("", 0, 0);

  print("Bem-vindo ao calculador de IMC.\n");
  print("Qqual seu nome?");
  p1.setName(stdin.readLineSync(encoding: utf8) ?? "");

  print("Informe seu peso");
  p1.setWeight(double.parse(stdin.readLineSync(encoding: utf8) ?? "0.0"));

  print("Informe sua altura em metros.");
  p1.setHeight(double.parse(stdin.readLineSync(encoding: utf8) ?? "0.0"));

  print("Calculando IMC...\n");
  double bmi = Bmi.calculateBMI(p1.getWeight(), p1.getHeight());

  String report = Bmi.report(bmi);

  print(
    "Nome: ${p1.getName()}\nPeso: ${p1.getWeight()}\nAltura: ${p1.getHeight()}\nIMC: $bmi\nResultado: $report",
  );
}
