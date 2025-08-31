import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  @override
  Widget build(BuildContext context) {
    int currentState = 0;
    bool isChecked = false;
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              margin: const EdgeInsets.only(top: 58),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(color: Colors.black),
              ),
              child: Text(
                'Back',
                style: TextStyle(fontSize: 12, color: Colors.black),
              ),
            ),
            Container(
              //decoration: BoxDecoration(border: Border.all(width: 2.0)),
              width: 350.0,
              margin: const EdgeInsets.only(top: 150),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create Account',
                    style: const TextStyle(
                      fontSize: 28.0,
                      color: Color(0xff222222),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    'Begin your registration process by providing your email address.',
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: Color(0xff595959),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  Row(
                    children: [
                      Text(
                        'Email address',
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: Color(0xff232323),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        '*',
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: Color(0xffAE0A0A),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Container(
                    height: 46.0,
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    margin: EdgeInsets.only(right: 10.0),
                    decoration: BoxDecoration(
                      border: Border.all(width: 0.5),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintStyle: TextStyle(fontSize: 12.0),
                        border: InputBorder.none,
                        hintText: 'e.g lobardzn@gmail.com',
                      ),
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          // width: MediaQuery.of(context).size.width/2,
                          decoration: BoxDecoration(color: Color(0xffE9E9E9)),
                          height: 1,
                        ),
                      ),
                      SizedBox(width: 20.0),
                      Text(
                        'or',
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: Color(0xff232323),
                        ),
                      ),
                      SizedBox(width: 20.0),
                      Expanded(
                        child: Container(
                          //width: MediaQuery.of(context).size.width/3,
                          decoration: BoxDecoration(color: Color(0xffE9E9E9)),
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.0),
                  Container(
                    height: 46,
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    margin: EdgeInsets.only(right: 10.0),
                    decoration: BoxDecoration(
                      border: Border.all(width: 0.5),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'images/google.png',
                          height: 20.0,
                          width: 20.0,
                        ),
                        const SizedBox(width: 5.0),
                        Text(
                          'Continue with google ',
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Color(0xff232323),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            Container(
              padding: const EdgeInsets.all(5.0),
      
              width: 297.0,
              margin: const EdgeInsets.only(left: 30),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          isChecked = !isChecked;
                          setState(() {
                            
                          });
                        },
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            border: Border.all(width: 1.0),
                            color: isChecked ? Colors.white : Color(0xffDDAA4F),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Text(
                        'I agree to the Saabbi’s Terms and Conditions.',
                        style: TextStyle(fontSize: 12.0),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Container(
                    width: 300.0,
                    height: 50,
                    //padding: const EdgeInsets.fromLTRB(40, 20, 40, 20),
                    //margin: const EdgeInsets.only(top: 650.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0),
                      color: Color(0xffDDAA4F),
                    ),
                    child: Center(
                      child: Text(
                        'Get Started',
                        style: TextStyle(
                          color: Color(0xff222222),
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Have an account?',
                        style: TextStyle(
                          color: Color(0xff222222),
                          fontSize: 12.0,
                        ),
                      ),
                      SizedBox(width: 5.0),
                      Text(
                        'Login',
                        style: TextStyle(color: Colors.red, fontSize: 12.0),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15.0),
          ],
        ),
      ),
    );
  }
}
