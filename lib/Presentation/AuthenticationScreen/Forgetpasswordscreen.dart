import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Otpscreen.dart';
import 'package:marriagehallbooking/Utils/CustomButton.dart';
import 'package:marriagehallbooking/Utils/Customtextfield.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class Forgetpasswordscreen extends StatefulWidget {
  const Forgetpasswordscreen({super.key});

  @override
  State<Forgetpasswordscreen> createState() => _ForgetpasswordscreenState();
}

class _ForgetpasswordscreenState extends State<Forgetpasswordscreen> {
  final registeremailcontroller = TextEditingController();
  bool _isLoading = false;

  void _onContinuePressed() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate OTP verification or network delay
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Otpscreen(email: registeremailcontroller.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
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
                  'assets/lock_img.jpg',
                  height: size.height * 0.3,
                  width: size.width,
                ),
                Text(
                  'Enter your registered email to receive the verification code.',
                  style: AppTextStyles.poppins(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                Form(
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: registeremailcontroller,
                        hintText: 'EMail',
                        prefixIcon: Icons.email,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          } else if (!RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$',
                          ).hasMatch(value)) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: size.height * 0.04),
                      _isLoading
                          ? CircularProgressIndicator()
                          : Custombutton(
                              onTap: _onContinuePressed,
                              text: 'Continue',
                              color: Colors.green,
                              height: size.height * 0.06,
                              fontsize: 14,
                              textclr: Colors.white,
                              fontweight: FontWeight.w600,
                            ),
                      SizedBox(height: size.height * 0.02),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
