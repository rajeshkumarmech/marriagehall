import 'package:flutter/material.dart';

class ReservationScreen extends StatefulWidget {
  final String name;
  final String phone;
  final String email;

  const ReservationScreen({
    Key? key,
    required this.name,
    required this.phone,
    required this.email,
  }) : super(key: key);

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  String selectedTitle = "Mr.";
  final TextEditingController dobController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        dobController.text = "${picked.month}/${picked.day}/${picked.year}";
      });
    }
  }

  Widget _titleButton(String title, double fontSize, double paddingV) {
    final isSelected = selectedTitle == title;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTitle = title),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: paddingV),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF00C853) : Colors.white,
            border: Border.all(color: const Color(0xFF00C853), width: 1.5),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF00C853),
                fontWeight: FontWeight.w600,
                fontSize: fontSize,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    final double fontSize = width * 0.04;
    final double buttonHeight = height * 0.065;
    final double fieldFontSize = width * 0.042;
    final double verticalPadding = height * 0.012;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Name of Reservation',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: width * 0.05,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.02,
        ),
        child: Column(
          children: [
            // Title Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _titleButton("Mr.", fontSize, verticalPadding),
                SizedBox(width: width * 0.03),
                _titleButton("Mrs.", fontSize, verticalPadding),
                SizedBox(width: width * 0.03),
                _titleButton("Ms.", fontSize, verticalPadding),
              ],
            ),
            SizedBox(height: height * 0.03),

            // Full Name Field
            _buildTextField(
              label: "Full Name",
              icon: Icons.person_outline,
              text: widget.name,
              fontSize: fieldFontSize,
            ),
            SizedBox(height: height * 0.02),

            // Nickname Field
            _buildTextField(
              label: "Nickname",
              icon: Icons.account_circle_outlined,
              fontSize: fieldFontSize,
            ),
            SizedBox(height: height * 0.02),

            // DOB Field
            _buildTextField(
              label: "Date of Birth",
              icon: Icons.calendar_month,
              controller: dobController,
              onTap: () => _selectDate(context),
              readOnly: true,
              fontSize: fieldFontSize,
            ),
            SizedBox(height: height * 0.02),

            // Email Field
            _buildTextField(
              label: "Email",
              icon: Icons.email_outlined,
              text: widget.email,
              readOnly: true,
              fontSize: fieldFontSize,
            ),
            SizedBox(height: height * 0.02),

            // Phone Field with flag
            TextField(
              controller: TextEditingController(text: widget.phone),
              readOnly: true,
              style: TextStyle(fontSize: fieldFontSize),
              decoration: InputDecoration(
                labelText: "Phone Number",
                labelStyle: TextStyle(fontSize: fieldFontSize),
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: width * 0.02),
                    Image.network(
                      'https://flagcdn.com/w20/us.png',
                      width: width * 0.06,
                      height: height * 0.03,
                    ),
                    SizedBox(width: width * 0.02),
                    Text("+1",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: fieldFontSize)),
                    SizedBox(width: width * 0.02),
                  ],
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const Spacer(),

            // Continue Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C853),
                minimumSize: Size(double.infinity, buttonHeight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Reservation Details Confirmed ✅'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: Text(
                "Continue",
                style: TextStyle(
                  fontSize: width * 0.05,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    String? text,
    TextEditingController? controller,
    bool readOnly = false,
    VoidCallback? onTap,
    required double fontSize,
  }) {
    return TextField(
      controller: controller ?? TextEditingController(text: text ?? ''),
      readOnly: readOnly,
      onTap: onTap,
      style: TextStyle(fontSize: fontSize),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: fontSize),
        prefixIcon: Icon(icon, size: fontSize * 1.4),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }
}
