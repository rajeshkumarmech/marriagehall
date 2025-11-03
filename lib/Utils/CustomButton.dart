import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class Custombutton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final Color color;
  final double height;
  final double width;
  final double fontsize;
  final Color textclr;
  final FontWeight fontweight;
  final TextStyle? textStyle;
  final BorderRadius borderRadius;

  const Custombutton({
    required this.onTap,
    required this.text,
    required this.color,
    required this.height,
    this.width = double.infinity,
    this.fontsize = 12,
    this.textclr = Colors.white,
    this.fontweight = FontWeight.w500,
    this.textStyle,
    this.borderRadius = const BorderRadius.all(Radius.circular(18)),
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(borderRadius: borderRadius, color: color),
        alignment: Alignment.center,
        child: Text(
          text,
          style:
              textStyle ??
              AppTextStyles.poppins(
                fontSize: fontsize,
                color: textclr,
                fontWeight: fontweight,
              ),
        ),
      ),
    );
  }
}
