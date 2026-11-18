
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatefulWidget {
  final String labelText;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final String? counterText;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final bool isPassword;

  const CustomTextField({
    super.key,
    this.controller,
    required this.labelText,
    this.inputFormatters,
    this.maxLength,
    this.counterText,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onSaved,
    this.isPassword = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      onSaved: widget.onSaved,
      
keyboardType: widget.keyboardType,
maxLength: widget.maxLength,

inputFormatters: widget.inputFormatters,

      obscureText: widget.isPassword && !isVisible,

      decoration: InputDecoration(
        labelText: widget.labelText,
counterText: widget.counterText,
        labelStyle: TextStyle(
          color: AppColors.heading,
          fontSize: 16,
        ),

        border: UnderlineInputBorder(),

        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey,
            width: 2,
          ),
        ),

        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.button,
            width: 2.5,
          ),
        ),

        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isVisible = !isVisible;
                  });
                },
                icon: Icon(
                  isVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: AppColors.heading,
                ),
              )
            : null,
      ),
    );
  }
}
