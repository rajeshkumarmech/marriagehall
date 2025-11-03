import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Loginscreen.dart';
import 'package:marriagehallbooking/Presentation/AuthenticationScreen/Registerverificationscreen.dart';
import 'package:marriagehallbooking/Utils/CustomButton.dart';
import 'package:marriagehallbooking/Utils/Customtextfield.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final remailcontroller = TextEditingController();
  final rpasswordcontroller = TextEditingController();
  final rcpasswordcontroller = TextEditingController();
  final rnamecontroller = TextEditingController();
  final rmobilenocontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool rememberMe = false;
  bool obscurePassword = true;

  void CreatePasswordVisibility() {
    setState(() {
      obscurePassword = !obscurePassword;
    });
  }

  @override
  void dispose() {
    remailcontroller.dispose();
    rpasswordcontroller.dispose();
    rcpasswordcontroller.dispose();
    super.dispose();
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
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.height * 0.02,
              vertical: size.height * 0.05,
            ),
            child: Column(
              children: [
                //SizedBox(height: size.height * 0.1),
                Image.asset(
                  'assets/img_m.jpg',
                  height: size.height * 0.2,
                  width: size.width * 0.3,
                ),

                Text(
                  "Create Your Account",
                  style: AppTextStyles.poppins(
                    fontSize: 24,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.2,
                  ),
                ),

                SizedBox(height: size.height * 0.02),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: rnamecontroller,
                        hintText: 'Name',
                        prefixIcon: Icons.person,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: size.height * 0.02),
                      CustomTextField(
                        controller: rmobilenocontroller,
                        hintText: 'Mobile No',
                        prefixIcon: Icons.mobile_friendly,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your mobile no';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: size.height * 0.02),

                      CustomTextField(
                        controller: remailcontroller,
                        hintText: 'Email ID',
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
                        controller: rpasswordcontroller,
                        hintText: 'Password',
                        prefixIcon: Icons.lock,
                        isPassword: true,
                        obscureText: obscurePassword,
                        onToggleVisibility: CreatePasswordVisibility,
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
                      // CustomTextField(
                      //   controller: rcpasswordcontroller,
                      //   hintText: 'Confirm Password',
                      //   prefixIcon: Icons.lock,
                      //   isPassword: true,
                      //   validator: (value) {
                      //     if (value == null || value.isEmpty) {
                      //       return 'Please enter your confirmation password';
                      //     } else if (value.length < 6) {
                      //       return 'Password must be at least 6 characters';
                      //     } else if (value != rpasswordcontroller.text) {
                      //       return 'Passwords do not match';
                      //     }
                      //     return null;
                      //   },
                      // ),
                    ],
                  ),
                ),

                SizedBox(height: size.height * 0.02),
                Custombutton(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Registerverificationscreen(
                          email: remailcontroller.text,
                        ),
                      ),
                    );
                  },
                  text: 'Register',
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
                    Text(
                      "Already have an  account? ",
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
                            builder: (context) => Loginscreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Sign in',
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
