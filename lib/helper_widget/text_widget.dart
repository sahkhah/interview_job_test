import 'package:flutter/material.dart';

class TextWidget {
  static Text titleText({required String text}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 28.0,
        color: Color(0xff222222),
        fontWeight: FontWeight.bold,
      ),
    );
  }

  static Text subtitleText({required String text, Color color =  const Color(0xff595959) }) {
    return Text(
      text,
      style: TextStyle(fontSize: 14.0, color: color),
    );
  }
}
