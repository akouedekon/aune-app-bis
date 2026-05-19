import 'package:aune_app/presentation/common/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PasswordInputWidget extends StatefulWidget {
  final String label;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  FormFieldSetter<String>? onSaved;
  final TextEditingController? controller;
  final String identifier;
  int maxLines;
  String initialValues = '';
  Color textColor;
  int? maxLenght;
  Widget? icon;
  FocusNode? focusNode;
  Function(String)? onChange;
  Function(String)? onSubmitted;
  void Function()? onEditingComplete;
  Function()? onTap;
  bool isEnabled;
  final EdgeInsetsGeometry contentPadding;
  final Color focusBorderColor;

  PasswordInputWidget({
    super.key,
    required this.label,
    required this.textInputAction,
    required this.keyboardType,
    this.validator,
    this.onSaved,
    this.controller,
    this.initialValues = '',
    this.maxLines = 1,
    this.textColor = Colors.white,
    this.maxLenght,
    this.icon,
    this.onChange,
    this.onTap,
    this.focusNode,
    this.onSubmitted,
    this.isEnabled = true,
    this.contentPadding =
        const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
    this.onEditingComplete,
    required this.identifier,
    this.inputFormatters,
    this.focusBorderColor = Colors.white,
  });

  @override
  State<PasswordInputWidget> createState() => _PasswordInputWidgetState();
}

class _PasswordInputWidgetState extends State<PasswordInputWidget> {
  late bool _passwordVisible;

  @override
  void initState() {
    _passwordVisible = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      identifier: widget.identifier,
      child: TextFormField(
        inputFormatters: widget.inputFormatters,
        textInputAction: widget.textInputAction,
        keyboardType: widget.keyboardType,
        obscureText: !_passwordVisible,
        maxLines: widget.maxLines,
        controller: widget.controller ??
            (widget.initialValues.isNotEmpty
                ? TextEditingController(text: widget.initialValues)
                : null),
        validator: widget.validator,
        autofocus: false,
        maxLength: widget.maxLenght,
        onSaved: widget.onSaved,
        onChanged: widget.onChange,
        enabled: widget.isEnabled,
        onEditingComplete: widget.onEditingComplete,
        onFieldSubmitted: widget.onSubmitted,
        onTap: widget.onTap,
        focusNode: widget.focusNode,
        style: TextStyle(
          fontSize: 15.sp,
          color: Colors.black,
        ),
        cursorColor: Colors.black,
        cursorWidth: 2,
        cursorHeight: 18,
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          suffixIcon: GestureDetector(
            onTap: () {
              setState(() {
                _passwordVisible = !_passwordVisible;
              });
            },
            child: Icon(
                _passwordVisible ? Icons.visibility : Icons.visibility_off),
          ),
          prefixIcon: widget.icon,
          contentPadding: widget.contentPadding,
          hintText: widget.label,
          errorStyle: kcBodyBoldStyle.copyWith(
            color: Colors.red,
          ),
          hintStyle: kcBodyStyle.copyWith(
              color: const Color(0xFF9FACBD), fontSize: 15),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 0.5,
              )),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 0.5,
              )),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(color: widget.focusBorderColor, width: 0)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.white, width: 0)),
          errorMaxLines: 4,
        ),
      ),
    );
  }
}
