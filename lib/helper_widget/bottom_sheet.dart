import 'package:flutter/material.dart';
import 'package:job_interview_task/bio_info.dart';
import 'package:job_interview_task/helper_widget/button_widget.dart';
import 'package:job_interview_task/helper_widget/text_widget.dart';

class BottomSheetEPage extends StatefulWidget {
  const BottomSheetEPage({super.key});

  @override
  State<BottomSheetEPage> createState() => _BottomSheetEPageState();
}

class _BottomSheetEPageState extends State<BottomSheetEPage> {
  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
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
              buttonWidget(text: 'Done'),
              //const SizedBox(height: 30.0,),
            ],
          ),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showBottomSheet(context),
          child: const Text("Open Bottom Sheet"),
        ),
      ),
    );
  }
}
