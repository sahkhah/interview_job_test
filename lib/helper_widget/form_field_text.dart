import 'package:flutter/material.dart';

class formFieldText extends StatelessWidget {
  String? text;
  formFieldText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(height: 1.8),
        children: [
          TextSpan(
            text: text,
            style: TextStyle(fontSize: 14.0, color: Color(0xff595959)),
          ),
          TextSpan(
            text: " * ",
            style: TextStyle(fontSize: 14.0, color: Color(0xffAE0A0A)),
          ),
        ],
      ),
    );
  }
}