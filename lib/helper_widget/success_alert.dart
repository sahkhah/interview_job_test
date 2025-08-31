import 'package:flutter/material.dart';



class SuccessAlert extends StatefulWidget {
  const SuccessAlert({super.key});

  @override
  State<SuccessAlert> createState() => _SuccessAlertState();
}

class _SuccessAlertState extends State<SuccessAlert> {
  bool _showAlert = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _showAlert
            ? Container(
              height: 80.0,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xffE6FAF4),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xff04C88D)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle,
                        color: Color(0xff03A071), size: 28),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Success Alert",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff03A071),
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
                    const SizedBox(width: 20.0,),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _showAlert = false;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(2.0)
                        ),
                        child: const Icon(Icons.close,
                            size: 20, color: Colors.black54),
                      ),
                    ),
                  ],
                ),
              )
            : const Text("No Alert"),
      ),
    );
  }
}
