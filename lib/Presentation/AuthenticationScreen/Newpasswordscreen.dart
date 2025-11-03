import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Loginscreen.dart';
import 'package:marriagehallbooking/Utils/CustomButton.dart';
import 'package:marriagehallbooking/Utils/Customtextfield.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class Newpasswordscreen extends StatefulWidget {
  const Newpasswordscreen({super.key});

  @override
  State<Newpasswordscreen> createState() => _NewpasswordscreenState();
}

class _NewpasswordscreenState extends State<Newpasswordscreen> {
  final createpasswordcontroller = TextEditingController();

  final conformpasswordcontroller = TextEditingController();
  bool obscureCreatePassword = true;
  bool obscureConfirmPassword = true;

  void toggleCreatePasswordVisibility() {
    setState(() {
      obscureCreatePassword = !obscureCreatePassword;
    });
  }

  void toggleConfirmPasswordVisibility() {
    setState(() {
      obscureConfirmPassword = !obscureConfirmPassword;
    });
  }

  bool rememberMe = false;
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
          'Create New Password',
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
            child: Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/pin-code.png',
                    height: size.height * 0.25,
                    width: double.infinity,
                  ),

                  SizedBox(height: size.height * 0.05),
                  Text(
                    'Create Your New Password',
                    style: AppTextStyles.poppins(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: size.height * 0.04),
                  CustomTextField(
                    controller: createpasswordcontroller,
                    hintText: 'Password',
                    prefixIcon: Icons.lock,
                    obscureText: obscureCreatePassword,
                    onToggleVisibility: toggleCreatePasswordVisibility,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: size.height * 0.02),

                  // Password Field
                  CustomTextField(
                    controller: conformpasswordcontroller,
                    hintText: 'Confirm Password',
                    prefixIcon: Icons.lock,
                    isPassword: true,
                    obscureText: obscureConfirmPassword,
                    onToggleVisibility: toggleConfirmPasswordVisibility,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your confirmation password';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      } else if (value != createpasswordcontroller.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: size.height * 0.08),

                  Custombutton(
                    onTap: () {
                      _showCustomDialog(context);
                    },
                    text: 'Continue',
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
      ),
    );
  }

  // Function to show the dialog
  _showCustomDialog(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    showDialog(
      context: context,
      builder: (context) {
        Future.delayed(Duration(seconds: 2), () {
          // First dismiss dialog
          Navigator.of(context).pop();
          // Then navigate to Login screen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Loginscreen()),
          );
        });
        return AlertDialog(
          //title: Text('Your Title Here'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Congratulations!',
                style: AppTextStyles.poppins(
                  color: Colors.green,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Password Created Sucessfully.',
                style: AppTextStyles.poppins(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          // actions: [
          //   Custombutton(
          //     onTap: () {
          //       Navigator.push(
          //         context,
          //         MaterialPageRoute(builder: (context) => Loginscreen()),
          //       );
          //     },
          //     text: 'Go to Login',
          //     color: Colors.green,
          //     height: size.height * 0.06,
          //     fontsize: 14,
          //     textclr: Colors.white,
          //     fontweight: FontWeight.w600,
          //   ),
          // ],
        );
      },
    );
  }
}
