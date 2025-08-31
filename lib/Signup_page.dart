import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  int currentStep = 0;
  bool isChecked = false;

  List<Step> getSteps() {
    return [
      Step(
        state: currentStep > 0 ? StepState.complete : StepState.editing,
        isActive: currentStep >= 0,
        title: Container(),
        label: Text('Account', style: TextStyle(fontSize: 12.0)),
        content: Text('Account'),
      //content: accountInfo(),
      ),
      Step(
        state: currentStep > 1 ? StepState.complete : StepState.disabled,
        isActive: currentStep >= 1,
        title: Container(),
        label: Text('Verification', style: TextStyle(fontSize: 12.0)),
        content: Container(),
      ),
      Step(
        //state: currentStep > 2 ? StepState.complete : StepState.disabled,
        isActive: currentStep >= 2,
        title: Container(),
        label: Text('Bio Information', style: TextStyle(fontSize: 12.0)),
        content: Container(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body:  Container(
        color: Colors.red,
        margin: const EdgeInsets.only(top: 30.0),
        child: Stepper(
                elevation: 0,
                type: StepperType.horizontal,
                steps: getSteps(),
                currentStep: currentStep,
                onStepTapped:
                    (value) => setState(() {
                      currentStep = value;
                    }),
                onStepContinue: () {
                  setState(() {
                    final isLastStep = currentStep == getSteps().length - 1;
                    if (isLastStep) {
                      //print('Completed ');
                    } else {
                      currentStep += 1;
                    }
                  });
                },
                onStepCancel:
                    currentStep == 0
                        ? null
                        : () {
                          setState(() {
                            currentStep -= 1;
                          });
                        },
                controlsBuilder: (context, details) {
                  return Row(
                    children: <Widget>[
                      Expanded(
                        child: GestureDetector(
                          onTap: details.onStepContinue,
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                            margin: const EdgeInsets.only(top: 44, left: 22.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Text(
                              'Continue',
                              style: TextStyle(fontSize: 12, color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: details.onStepCancel,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                          margin: const EdgeInsets.only(top: 44, left: 22.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(color: Colors.black),
                          ),
                          child: Text(
                            'Back',
                            style: TextStyle(fontSize: 12, color: Colors.black),
                          ),
                        ),
                      ),
                      /*   TextButton(
                     onPressed: details.onStepContinue,
                     child: Text('Continue to Step ${details.stepIndex + 1}'),
                   ), */
                      /*   TextButton(
                     onPressed: details.onStepCancel,
                     child: Text('Back to Step ${details.stepIndex - 1}'),
                   ), */
                    ],
                  );
                },
              ),
      ),
    );
  }
}


