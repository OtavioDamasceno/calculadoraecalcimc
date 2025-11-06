import 'package:calcimc/widgets/my_elevated_button.dart';
import 'package:calcimc/widgets/my_text_field.dart';
import 'package:flutter/material.dart';

class TabImc extends StatefulWidget {
  const TabImc({super.key});

  @override
  State<TabImc> createState() => _TabImcState();
}

class _TabImcState extends State<TabImc> {
  TextEditingController alturaController = TextEditingController();
  TextEditingController pesoController = TextEditingController();
  String resultadoTexto = '';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(50),
        child: Column(
          children: [
            Text(
              "Calculadora de Imc",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            MyTextField(
              controller: alturaController,
              hintText: 'digite a sua altura',
              labelText: "digite sua altura",
            ),
            SizedBox(height: 16),
            MyTextField(
              controller: pesoController,
              hintText: 'digite seu peso',
              labelText: 'digite seu peso',
            ),
            SizedBox(height: 16),
            MyElevatedButton(onPressed: calcImc),
            SizedBox(height: 10),
            Text(resultadoTexto),
          ],
        ),
      ),
    );
  }

  void calcImc() {
    double altura = double.parse(alturaController.text);
    double peso = double.parse(pesoController.text);
    double imc = peso / (altura * altura);

    String classificacao = '';
    if (imc < 18.5) {
      classificacao = 'Abaixo do peso';
    } else if (imc > 18.5 && imc < 24.9) {
      classificacao = 'peso normal';
    } else if (imc > 24.9 && imc < 29.0) {
      classificacao = 'Sobrepeso';
    } else if (imc > 29 && imc < 34.9) {
      classificacao = 'Obesidade grau I';
    } else if (imc > 35 && imc < 39.9) {
      classificacao = 'obesidade grau II';
    } else if (imc >= 40) {
      classificacao = 'obesidade grau III';
    }
    setState(() {
      resultadoTexto = 'seu IMC é ${imc.toStringAsFixed(2)}\n$classificacao';
    });
  }
}
