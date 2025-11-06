import 'package:flutter/material.dart';

class MyCalcButton extends StatefulWidget {
  final String Title;
  final Color btnColor;
  final Color tittleColor;
  final Function() onPressedFunction;
  const MyCalcButton({
    super.key,
    required this.Title,
    required this.btnColor,
    required this.onPressedFunction,
    required this.tittleColor,
  });

  @override
  State<MyCalcButton> createState() => _MyCalcButtonState();
}

class _MyCalcButtonState extends State<MyCalcButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressedFunction,
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.btnColor,
        shape: CircleBorder(),
        fixedSize: const Size(95, 95),
      ),
      child: Text(
        widget.Title,
        style: TextStyle(fontSize: 30, color: widget.tittleColor),
      ),
    );
  }
}
