import 'package:flutter/material.dart';
import 'package:job_interview_task/Signup_page.dart';
import 'package:job_interview_task/account.dart';
import 'package:job_interview_task/bio_info.dart';
import 'package:job_interview_task/helper_widget/bottom_sheet.dart';
import 'package:job_interview_task/helper_widget/drop_downbutton.dart';
import 'package:job_interview_task/helper_widget/password_strength_widget.dart';
import 'package:job_interview_task/helper_widget/success_alert.dart';
import 'package:job_interview_task/onboarding_screen.dart';
import 'package:job_interview_task/verify.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: OnboardingScreen(),
    );
  }
}
