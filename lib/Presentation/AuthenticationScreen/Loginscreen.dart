import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Forgetpasswordscreen.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Registerscreen.dart';
import 'package:marriagehallbooking/Presentation/Home/Homescreen.dart';
import 'package:marriagehallbooking/Utils/CustomButton.dart';
import 'package:marriagehallbooking/Utils/Customtextfield.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool rememberMe = false;
  bool obscurePassword = true;

  void togglePasswordVisibility() {
    setState(() {
      obscurePassword = !obscurePassword;
    });
  }

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  void _submitButton() {
    if (_formKey.currentState!.validate()) {
      String email = emailcontroller.text.trim();
      String password = passwordcontroller.text.trim();
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Homescreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.height * 0.02,
              vertical: size.height * 0.05,
            ),
            child: Column(
              children: [
                SizedBox(height: size.height * 0.1),
                Image.asset(
                  'assets/img_m.jpg',
                  height: size.height * 0.2,
                  width: size.width * 0.3,
                ),

                Text(
                  "Let's you login",
                  style: AppTextStyles.poppins(
                    fontSize: 24,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.2,
                  ),
                ),

                SizedBox(height: size.height * 0.02),
                Form(
                  child: Column(
                    children: [
                      // Email Field
                      CustomTextField(
                        controller: emailcontroller,
                        hintText: 'Email',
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
                      SizedBox(height: size.height * 0.02),

                      // Password Field
                      CustomTextField(
                        controller: passwordcontroller,
                        hintText: 'Password',
                        prefixIcon: Icons.lock,
                        isPassword: true,
                        obscureText: obscurePassword,
                        onToggleVisibility: togglePasswordVisibility,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: rememberMe,
                      activeColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      onChanged: (value) {
                        setState(() {
                          rememberMe = value!;
                        });
                      },
                    ),
                    Text(
                      'Remember',
                      style: AppTextStyles.poppins(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.02),
                Custombutton(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Homescreen()),
                    );
                  },
                  text: 'Sign in',
                  color: Colors.green,
                  height: size.height * 0.06,
                  fontsize: 14,
                  textclr: Colors.white,
                  fontweight: FontWeight.w600,
                ),

                SizedBox(height: size.height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Forgetpasswordscreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Forgot password?',
                        style: AppTextStyles.poppins(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.02),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: AppTextStyles.poppins(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Registerscreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Sign up',
                        style: AppTextStyles.poppins(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
