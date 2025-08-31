import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:job_interview_task/helper_widget/back_widget.dart';
import 'package:job_interview_task/helper_widget/button_widget.dart';
import 'package:job_interview_task/helper_widget/text_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyOtpPage extends StatefulWidget {
  const VerifyOtpPage({super.key});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  int _secondsRemaining = 30;
  TextEditingController otpController = TextEditingController();
  Timer? _timer;
  bool _enableResend = false;
  String otp = "";

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 30;
    _enableResend = false;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        setState(() {
          _enableResend = true;
        });
        _timer?.cancel();
      }
    });
  }

  void _resendCode() {
    _startTimer();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("OTP resent")));
  }

  void _verifyOtp() {
    if (otp.length == 6) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Verifying OTP: $otp")));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a valid 6-digit OTP")),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Container(
        margin: const EdgeInsets.only(left: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            backButton(),
            Container(
              margin: const EdgeInsets.only(left: 12, top: 190.0),
              width: 351.0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 TextWidget.titleText(text: 'Verify'),
                  const SizedBox(height: 10.0),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(height: 1.8),
                      children: [
                        TextSpan(
                          text:
                              "Please enter the 6-digit OTP sent to your email address, number ",
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Color(0xff595959),
                          ),
                        ),
                        TextSpan(
                          text: "lobar***@gmail.com ",
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Color(0xff03A071),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  PinCodeTextField(
                    textStyle: TextStyle(
                      fontSize: 15.0,
                      color: Color(0xff222222),
                    ),
                    controller: otpController,
                    appContext: context,
                    length: 6,
                    keyboardType: TextInputType.number,
                    animationType: AnimationType.scale,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(16.0),
                      fieldHeight: 50,
                      fieldWidth: 50,
                      activeFillColor: Color(0xffFFFFFF),
                      inactiveFillColor: Color(0xffFFFFFF),
                      selectedFillColor: Color(0xffFFFFFF),
                      activeColor: Color(0xffDDAA4F),
                      inactiveColor: Color(0xffE9E9E9),
                      selectedColor: Color(0xffDDAA4F),
                      borderWidth: 0.5,
                      activeBorderWidth: 1.0,
                    ),
                    animationDuration: const Duration(milliseconds: 300),
                    enableActiveFill: true,
                    onChanged: (value) {
                      otp = value;
                    },
                  ),
                  const SizedBox(height: 20),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(height: 1.8),
                      children: [
                        TextSpan(
                          text: "Didn’t get OTP? ",
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Color(0xff525252),
                          ),
                        ),
                        TextSpan(
                          text: "Resend in ",
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Color(0xff222222),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: "0.6s ",
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Color(0xff04C88D),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            buttonWidget(text: 'Next',),
            SizedBox(height: 30.0),
          ],
        ),
      ),
    );
  }
}



/*  Text(
                    _enableResend
                        ? "Didn’t receive code?"
                        : "Resend code in $_secondsRemaining seconds",
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _enableResend ? _resendCode : null,
                    child: const Text("Resend OTP"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _verifyOtp,
                    child: const Text("Verify OTP"), 
                  ),*/
//Success alert button
/* Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 28),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Success Alert",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Yeeeah! Your verification is successful",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _showAlert = false;
                        });
                      },
                      child: const Icon(Icons.close,
                          size: 20, color: Colors.black54),
                    ),
                  ],
                ),
              ) */
