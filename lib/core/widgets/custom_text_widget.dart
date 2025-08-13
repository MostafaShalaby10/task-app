import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({
    super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.decoration,
  });
  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,

      textAlign: textAlign ?? TextAlign.start,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        color: color,
        decoration: decoration,
        fontSize: fontSize?.sp,
        fontWeight: fontWeight,
      ),
    );
  }
}
