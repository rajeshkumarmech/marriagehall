import 'dart:async';

import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Newpasswordscreen.dart';
import 'package:marriagehallbooking/Utils/CustomButton.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class Otpscreen extends StatefulWidget {
  final String email;
  const Otpscreen({super.key, required this.email});

  @override
  State<Otpscreen> createState() => _OtpscreenState();
}

class _OtpscreenState extends State<Otpscreen> {
  int _seconds = 60;
  Timer? _timer;
  bool _canResend = false;

  void _startTimer() {
    setState(() {
      _seconds = 60;
      _canResend = false;
    });

    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 18),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Forgot Password',
          style: AppTextStyles.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.height * 0.02,
              vertical: size.height * 0.10,
            ),

            child: Column(
              children: [
                Image.asset(
                  'assets/forgot-password.png',
                  height: size.height * 0.3,
                  width: size.width,
                ),
                SizedBox(height: size.height * 0.02),
                Text(
                  'Otp has been send to ${widget.email}',
                  style: AppTextStyles.poppins(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: size.width * 0.15,
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        decoration: InputDecoration(
                          counterText: '',
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Colors.green,
                              width: 2,
                            ),
                          ),
                        ),
                        onChanged: (value) {
                          if (value.length == 1 && index < 3) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.isEmpty && index > 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                      ),
                    );
                  }),
                ),
                SizedBox(height: size.height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Resend code in $_seconds s'),

                    TextButton(
                      onPressed: () {
                        _startTimer();
                      },
                      child: Text('Resend '),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.1),
                Custombutton(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Newpasswordscreen(),
                      ),
                    );
                  },
                  text: 'Verify',
                  color: Colors.green,
                  height: size.height * 0.06,
                  fontsize: 14,
                  textclr: Colors.white,
                  fontweight: FontWeight.w600,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
