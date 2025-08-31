import 'package:flutter/material.dart';

class formFieldBox extends StatelessWidget {
  String? hintText;
  TextEditingController? controller;

  formFieldBox({super.key, required this.controller, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10.0),
      //margin: const EdgeInsets.only(left: 20.0, right: 20.0),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffE9E9E9)),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(color: Color(0xffBABABA), fontSize: 12.0),
        ),
      ),
    );
  }
}