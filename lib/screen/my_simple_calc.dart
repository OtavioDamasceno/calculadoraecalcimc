import 'package:calcimc/widgets/my_calc_button.dart';
import 'package:flutter/material.dart';

class TabSimpleCalc extends StatefulWidget {
  const TabSimpleCalc({super.key});

  @override
  State<TabSimpleCalc> createState() => _TabSimpleCalcState();
}

class _TabSimpleCalcState extends State<TabSimpleCalc> {
  String display = '0';
  String operador = '';
  double? valorAnterior;
  void pressionarBotao(String valor) {
    setState(() {
      if (valor == 'AC') {
        display = '0';
        operador = '';
        valorAnterior = null;
      } else if (valor == '+' || valor == '-' || valor == 'X' || valor == '/') {
        operador = valor;
        valorAnterior = double.tryParse(display);
        display = '0';
      } else if (valor == '=') {
        if (valorAnterior != null && operador.isNotEmpty) {
          double atual = double.tryParse(display) ?? 0;
          double resultado = 0;

          switch (operador) {
            case '+':
              resultado = valorAnterior! + atual;
              break;
            case '-':
              resultado = valorAnterior! - atual;
              break;
            case 'X':
              resultado = valorAnterior! * atual;
              break;
            case '/':
              resultado = atual == 0 ? 0 : valorAnterior! / atual;
              break;
          }

          display = resultado.toStringAsFixed(2);
          operador = '';
          valorAnterior = null;
        }
      } else {
        if (display == '0') {
          display = valor;
        } else {
          display += valor;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(padding: EdgeInsetsGeometry.all(10)),
                Text(
                  display,
                  textAlign: TextAlign.left,
                  style: TextStyle(color: Colors.black, fontSize: 100),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MyCalcButton(
                  Title: 'AC',
                  btnColor: Colors.grey,
                  tittleColor: Colors.black,
                  onPressedFunction: () => pressionarBotao('AC'),
                ),
                MyCalcButton(
                  Title: '+/-',
                  btnColor: Colors.grey,
                  tittleColor: Colors.black,
                  onPressedFunction: () {},
                ),
                MyCalcButton(
                  Title: '%',
                  btnColor: Colors.grey,
                  tittleColor: Colors.black,
                  onPressedFunction: () {},
                ),
                MyCalcButton(
                  Title: '/',
                  btnColor: Colors.amber,
                  tittleColor: Colors.black,
                  onPressedFunction: () => pressionarBotao('/'),
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                for (var n in ['7', '8', '9'])
                  MyCalcButton(
                    Title: n,
                    btnColor: Colors.grey,
                    onPressedFunction: () => pressionarBotao(n),
                    tittleColor: Colors.black,
                  ),
                MyCalcButton(
                  Title: 'X',
                  btnColor: Colors.amber,
                  onPressedFunction: () => pressionarBotao('X'),
                  tittleColor: Colors.black,
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                for (var n in ['4', '5', '6'])
                  MyCalcButton(
                    Title: n,
                    btnColor: Colors.grey,
                    onPressedFunction: () => pressionarBotao(n),
                    tittleColor: Colors.black,
                  ),

                MyCalcButton(
                  Title: '-',
                  btnColor: Colors.amber,
                  onPressedFunction: () => pressionarBotao('-'),
                  tittleColor: Colors.black,
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                for (var n in ['1', '2', '3'])
                  MyCalcButton(
                    Title: n,
                    btnColor: Colors.grey,
                    onPressedFunction: () => pressionarBotao(n),
                    tittleColor: Colors.black,
                  ),

                MyCalcButton(
                  Title: '+',
                  btnColor: Colors.amber,
                  onPressedFunction: () => pressionarBotao("+"),
                  tittleColor: Colors.black,
                ),
              ],
            ),
            Row(
              children: [
                MyCalcButton(
                  Title: '0',
                  btnColor: Colors.grey,
                  onPressedFunction: () => pressionarBotao('0'),
                  tittleColor: Colors.black,
                ),
                MyCalcButton(
                  Title: '.',
                  btnColor: Colors.grey,
                  tittleColor: Colors.black,
                  onPressedFunction: () => pressionarBotao('.'),
                ),
                MyCalcButton(
                  Title: '=',
                  btnColor: Colors.amber,
                  tittleColor: Colors.black,
                  onPressedFunction: () => pressionarBotao('='),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
