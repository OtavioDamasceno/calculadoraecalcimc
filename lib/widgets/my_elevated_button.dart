import 'package:flutter/material.dart';

class MyElevatedButton extends StatefulWidget {
  final Function() onPressed;
  const MyElevatedButton({super.key, required this.onPressed});

  @override
  State<MyElevatedButton> createState() => _MyElevatedButtonState();
}

class _MyElevatedButtonState extends State<MyElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
      child: Text(
        'calcular',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
