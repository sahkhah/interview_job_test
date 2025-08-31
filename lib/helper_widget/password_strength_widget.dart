import 'package:flutter/material.dart';

class PasswordStrengthScreen extends StatefulWidget {
  const PasswordStrengthScreen({super.key});

  @override
  State<PasswordStrengthScreen> createState() => _PasswordStrengthScreenState();
}

class _PasswordStrengthScreenState extends State<PasswordStrengthScreen> {
  double strength = 0;
  String displayText = "Enter Password";
  bool isObscure = true;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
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
                    suffixIcon: IconButton(
                      icon: Icon(
                        isObscure ? Icons.visibility_off : Icons.visibility,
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
                backgroundColor: Colors.grey[300],
                color:
                    strength <= 0.25
                        ? Colors.red
                        : strength == 0.5
                        ? Colors.orange
                        : strength == 0.75
                        ? Colors.blue
                        : Colors.green,
                minHeight: 10,
                borderRadius: const BorderRadius.all(Radius.circular(10)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
/* const SizedBox(height: 10),
             Text(
              displayText,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: strength <= 0.25
                    ? Colors.red
                    : strength == 0.5
                        ? Colors.orange
                        : strength == 0.75
                            ? Colors.blue
                            : Colors.green,
              ),
            ), */