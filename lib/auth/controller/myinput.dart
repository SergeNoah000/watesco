import 'package:flutter/material.dart';

class myInput extends StatefulWidget {
  final controller;
  final String hint;

  const myInput({
    super.key,
    required this.controller,
    required this.hint,
});

  @override
  State<myInput> createState() => _myInputState();
}

class _myInputState extends State<myInput> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      decoration: InputDecoration(
        enabledBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFF81C784))
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF81C784))
        ),
        fillColor: Colors.white,
        hintText: widget.hint,
        hintStyle: const TextStyle(color: Colors.black)
      ),
    );
  }
}
