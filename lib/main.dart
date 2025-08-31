import 'package:flutter/material.dart';
import 'package:job_interview_task/Signup_page.dart';
import 'package:job_interview_task/account.dart';
import 'package:job_interview_task/home_page.dart';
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
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple,),
      ),
      home: VerifyOtpPage(),
    );
  }
}


