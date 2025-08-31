import 'package:flutter/material.dart';

class ConfirmPasswordField extends StatefulWidget {
  const ConfirmPasswordField({super.key});

  @override
  State<ConfirmPasswordField> createState() => _ConfirmPasswordFieldState();
}

class _ConfirmPasswordFieldState extends State<ConfirmPasswordField> {
  @override
  Widget build(BuildContext context) {
    bool isObscure = true;
    double strength = 0;
    String displayText = "Enter Password";

    // Simple password strength checker
    void checkPassword(String value) {
      double newStrength = 0;
      if (value.isEmpty) {
        newStrength = 0;
        displayText = "Enter Password";
      } else if (value.length < 6) {
        newStrength = 0.25;
        displayText = "Weak";
      } else if (value.length < 10) {
        newStrength = 0.5;
        displayText = "Medium";
      } else {
        bool hasLetters = value.contains(RegExp(r'[A-Za-z]'));
        bool hasDigits = value.contains(RegExp(r'[0-9]'));
        bool hasSpecial = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
        if (hasLetters & hasDigits & hasSpecial) {
          newStrength = 1.0;
          displayText = "Strong";
        } else {
          newStrength = 0.75;
          displayText = "Good";
        }
      }

      setState(() {
        strength = newStrength;
      });
    }

    return Container(
      child: Container(
        padding: const EdgeInsets.only(left: 10.0),
        //margin: const EdgeInsets.only(left: 20.0, right: 20.0),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffE9E9E9)),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: TextField(
          obscureText: isObscure,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: "Enter password",
            hintStyle: TextStyle(color: Color(0xffBABABA), fontSize: 12.0),
            suffixIcon: IconButton(
              icon: Icon(
                color: Color(0xffBABABA),
                isObscure
                    ? Icons.visibility_off_outlined
                    // ignore: dead_code
                    : Icons.visibility,
              ),
              onPressed: () {
                setState(() {
                  isObscure = !isObscure;
                });
              },
            ),
          ),
          onChanged: (value) => checkPassword(value),
        ),
      ),
    );
  }
}
