import 'package:flutter/material.dart';

class buttonWidget extends StatelessWidget {
  String? text;
  buttonWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300.0,
        height: 50,
        //padding: const EdgeInsets.fromLTRB(40, 20, 40, 20),
        //margin: const EdgeInsets.only(left: 38.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: Color(0xffDDAA4F),
        ),
        child: Center(
          child: Text(
            text!,
            style: TextStyle(
              color: Color(0xff222222),
              fontWeight: FontWeight.bold,
              fontSize: 14.0,
            ),
          ),
        ),
      ),
    );
  }
}