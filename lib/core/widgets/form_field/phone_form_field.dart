import 'package:flutter/material.dart';

class PhoneFormField extends StatelessWidget {
  const PhoneFormField({super.key , required this.controller});
final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },

      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
          borderRadius: BorderRadius.circular(12.0),
        ),
        hintText: 'Phone Number',
        prefixIcon: const Icon(Icons.phone),

        border: const OutlineInputBorder(),
      ),
      keyboardType: TextInputType.phone,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your phone number';
        }
       
        return null;
      },
    );
  }
}