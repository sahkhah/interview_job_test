import 'package:flutter/material.dart';
import 'package:job_interview_task/helper_widget/back_widget.dart';
import 'package:job_interview_task/helper_widget/button_widget.dart';
import 'package:job_interview_task/helper_widget/text_widget.dart';

class BioInfoPage extends StatefulWidget {
  const BioInfoPage({super.key});

  @override
  State<BioInfoPage> createState() => _BioInfoPageState();
}

class _BioInfoPageState extends State<BioInfoPage> {
  TextEditingController nameController = TextEditingController();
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
      backgroundColor: Color(0xffFFFFFF),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(left: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              backButton(),
              Container(
                margin: const EdgeInsets.only(top: 150),
                width: 351,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget.titleText(text: 'Bio Information'),
                    const SizedBox(height: 10.0),
                    TextWidget.subtitleText(
                      text: 'Kindly provide your basic information',
                    ),
                    const SizedBox(height: 20.0),
                    Row(
                      children: [
                        Container(
                          height: 100.0,
                          width: 100.0,
                          decoration: BoxDecoration(
                            color: Color(0xffF7F7F7),
                            borderRadius: BorderRadius.circular(64.0),
                          ),
                          child: Icon(Icons.image_outlined, size: 24),
                        ),
                        const SizedBox(width: 5.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget.subtitleText(text: 'Profile Image'),
                            TextWidget.subtitleText(
                              text: 'Upload profile image',
                              color: Color(0xffA70609),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20.0),
                    formFieldText(text: 'Full name '),
                    const SizedBox(height: 10.0),
                    formFieldBox(
                      controller: nameController,
                      hintText: 'Enter your full name',
                    ),
                    const SizedBox(height: 20.0),
                    formFieldText(text: 'Date of Birth '),
                    const SizedBox(height: 10.0),
                    formFieldBox(controller: nameController, hintText: 'D O B'),
                    const SizedBox(height: 20.0),
                    formFieldText(text: 'Gender '),
                    const SizedBox(height: 10.0),
                    formFieldBox(
                      controller: nameController,
                      hintText: 'Select Gender',
                    ),
                    const SizedBox(height: 20.0),
                    formFieldText(text: 'Saabbi Tag '),
                    const SizedBox(height: 10.0),
                    formFieldBox(
                      controller: nameController,
                      hintText: 'Enter a username',
                    ),
                    const SizedBox(height: 20.0),
                    formFieldText(text: 'Password '),
                    const SizedBox(height: 10.0),
                    passwordTextfield(),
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
                    const SizedBox(height: 20.0),
                    formFieldText(text: 'Confirm password '),
                    const SizedBox(height: 10.0),
                    passwordTextfield(),
                    const SizedBox(height: 40.0,),
                    buttonWidget(text: 'Submit'),
                    const SizedBox(height: 40.0,),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  passwordTextfield() {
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
        ],
      ),
    );
  }
}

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
