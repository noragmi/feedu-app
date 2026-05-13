import 'package:flutter/material.dart';

class TextFieldBox extends StatelessWidget {
  const TextFieldBox({
    super.key, required this.hint, required this.label, this.controller, required this.obscureText, this.keyboardType, this.validator, this.textInputAction,
 
  });
  final String hint;
  final String label;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  // not used yet 

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.directional(
        start: 3,
        end: 20,
        top: 1,
        bottom: 1,
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(label),
      
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          textInputAction: textInputAction,

          decoration: InputDecoration(
            hintText: hint,

            filled: true,
            fillColor: Colors.grey.shade50,

            contentPadding:  EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.grey.shade300,
              ),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.grey.shade300,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:  BorderSide(
                color: Color.fromARGB(0, 187, 118, 255),
                width: 1.5,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:  BorderSide(
                color: Colors.red,
              ),
            ),
          ),),
        ],
      ),
    );
  }
}
