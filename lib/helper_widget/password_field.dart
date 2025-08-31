import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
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
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: strength,
            backgroundColor: Color(0xffE9E9E9),
            color:
                strength <= 0.25
                    ? Color(0xffDDAA4F)
                    : strength == 0.5
                    ? Color(0xffDDAA4F)
                    : strength == 0.75
                    ? Color(0xff04C88D)
                    : Color(0xff04C88D),
            minHeight: 5,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
        ],
      ),
    );
  }
}
