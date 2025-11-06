import 'package:calcimc/screen/my_simple_calc.dart';
import 'package:calcimc/screen/tab_imc.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('Calculadora'),
          foregroundColor: Colors.white,
          backgroundColor: Colors.black,
          centerTitle: true,
          bottom: TabBar(
            tabs: <Widget>[
              Tab(
                child: Text(
                  'imc',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                icon: Icon(Icons.accessibility_rounded),
              ),
              Tab(
                child: Text(
                  'calculadora simples',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                icon: Icon(Icons.calculate),
              ),
            ],
          ),
        ),
        body: TabBarView(children: <Widget>[TabImc(), TabSimpleCalc()]),
      ),
    );
  }
}
