import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFormField extends StatelessWidget {
  String nameofForm;
  TextEditingController customCont;
  TextInputType customType;
  RegExp customRegExp;
  void Function(String)? OnChanged;
  final String? Function(String?)? customValidator;
  CustomTextFormField({
    super.key,
    required this.nameofForm,
    required this.customCont,
    required this.customType,
    required this.customRegExp,
    required this.OnChanged,
    this.customValidator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.black,
      keyboardType: customType,
      inputFormatters: [FilteringTextInputFormatter.allow(customRegExp)],

      decoration: InputDecoration(
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        hint: Text(nameofForm),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.red,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.red,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.surface,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),
      ),
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      onChanged: OnChanged,
      validator: customValidator,
    );
  }
}
