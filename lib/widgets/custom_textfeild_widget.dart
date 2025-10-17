import 'package:flutter/material.dart';

class CustomTextfeildWidget extends StatelessWidget {
  final TextEditingController textEditingController;
  final FocusNode focusNode;
  final String hintText;
  final ValueChanged<String> onChanged;
  const CustomTextfeildWidget({super.key, required this.focusNode, required this.textEditingController, required  this.onChanged,
  required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textEditingController,
      focusNode: focusNode,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
          filled: true,
          fillColor: Color(0xffF4F6F9),
          border: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Color(0xffDADADA)
              )
          )
      ),
    );
  }
}
