import 'package:chat_app/core/service/shared_prefrences.dart';
import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/core/widgets/custom_text_widget.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.function, required this.text});
  final Function() function;
  final String text;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      color: Theme.of(context).primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      minWidth: double.infinity,
      onPressed: function,
      child: CustomTextWidget(
        color: SharedPrefs.getData(key: "theme") == "dark"
            ? AppColors().blackColor
            : AppColors().whiteColor,
        text: text,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
