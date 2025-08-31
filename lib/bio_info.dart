import 'package:flutter/material.dart';
import 'package:job_interview_task/helper_widget/back_widget.dart';
import 'package:job_interview_task/helper_widget/button_widget.dart';
import 'package:job_interview_task/helper_widget/confirm_pass_field.dart';
import 'package:job_interview_task/helper_widget/drop_downbutton.dart';
import 'package:job_interview_task/helper_widget/form_field_text.dart';
import 'package:job_interview_task/helper_widget/password_field.dart';
import 'package:job_interview_task/helper_widget/text_field_box.dart';
import 'package:job_interview_task/helper_widget/text_widget.dart';

class BioInfoPage extends StatefulWidget {
  const BioInfoPage({super.key});

  @override
  State<BioInfoPage> createState() => _BioInfoPageState();
}

class _BioInfoPageState extends State<BioInfoPage> {
  TextEditingController nameController = TextEditingController();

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
                    DropdownExample(),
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
                    PasswordField(),
                    const SizedBox(height: 20.0),
                    formFieldText(text: 'Confirm password '),
                    const SizedBox(height: 10.0),
                    ConfirmPasswordField(),
                    const SizedBox(height: 40.0),
                    GestureDetector(
                      onTap: () {
                        showBottomSheet(context);
                      },
                      child: buttonWidget(text: 'Submit'),
                    ),
                    const SizedBox(height: 40.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic> showBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.0),
          topRight: Radius.circular(32.0),
        ),
      ),
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32.0),
              topRight: Radius.circular(32.0),
            ),
            color: Color(0xffFFFFFF),
          ),
          //padding: const EdgeInsets.all(32),
          width: 380,
          height: 400,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              TextWidget.titleText(text: 'Congratulations'),
              RichText(
                text: TextSpan(
                  style: TextStyle(height: 1.8),
                  children: [
                    TextSpan(
                      text: "Welcome to  ",
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Color(0xff595959),
                      ),
                    ),
                    TextSpan(
                      text: " Saabbi. ",
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Color(0xffAE0A0A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5.0),
              TextWidget.subtitleText(
                text: 'You have successfully created your account.',
              ),
              //Spacer(),
              const SizedBox(height: 100.0),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: buttonWidget(text: 'Done')),
              //const SizedBox(height: 30.0,),
            ],
          ),
        );
      },
    );
  }
}
