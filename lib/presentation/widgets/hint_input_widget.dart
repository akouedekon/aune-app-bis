import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Modern outlined text input with an above-field label, smooth focus border
/// animation, and clean spacing. Replaces the old hint-only field.
// ignore: must_be_immutable
class HintInputWidget extends StatefulWidget {
  final String label;
  final String? hint;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  FormFieldSetter<String>? onSaved;
  final TextEditingController? controller;
  final String identifier;
  int maxLines;
  bool obscureText;
  String initialValues;
  int? maxLenght;
  Widget? icon;
  Widget? suffixIcon;
  FocusNode? focusNode;
  Function(String)? onChange;
  Function(String)? onSubmitted;
  void Function()? onEditingComplete;
  Function()? onTap;
  bool isEnabled;
  final EdgeInsetsGeometry contentPadding;
  final bool showLabel;

  HintInputWidget({
    super.key,
    required this.label,
    this.hint,
    required this.textInputAction,
    required this.keyboardType,
    this.validator,
    this.onSaved,
    this.controller,
    this.initialValues = '',
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLenght,
    this.icon,
    this.onChange,
    this.onTap,
    this.focusNode,
    this.suffixIcon,
    this.onSubmitted,
    this.isEnabled = true,
    this.contentPadding =
        const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
    this.onEditingComplete,
    required this.identifier,
    this.inputFormatters,
    this.showLabel = true,
  });

  @override
  State<HintInputWidget> createState() => _HintInputWidgetState();
}

class _HintInputWidgetState extends State<HintInputWidget> {
  late FocusNode _focusNode;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_handleFocus);
  }

  void _handleFocus() {
    if (mounted) setState(() => _focused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocus);
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  OutlineInputBorder _border(Color color, {double width = 1.2}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      identifier: widget.identifier,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.showLabel) ...[
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                widget.label,
                style: kcCaptionBoldStyle.copyWith(
                  color: _focused ? kcPrimaryColor : kcInk700,
                  fontSize: 13,
                ),
              ),
            ),
          ],
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: _focused
                  ? [
                      BoxShadow(
                        color: kcPrimaryColor.withOpacity(0.10),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: TextFormField(
              inputFormatters: widget.inputFormatters,
              textInputAction: widget.textInputAction,
              keyboardType: widget.keyboardType,
              obscureText: widget.obscureText,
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
              focusNode: _focusNode,
              style: kcBodyStyle.copyWith(color: kcInk900, fontSize: 15.5),
              cursorColor: kcPrimaryColor,
              cursorWidth: 2,
              decoration: InputDecoration(
                fillColor: kcWhite,
                filled: true,
                suffixIcon: widget.suffixIcon,
                prefixIcon: widget.icon,
                contentPadding: widget.contentPadding,
                hintText: widget.hint ?? widget.label,
                hintStyle:
                    kcBodyStyle.copyWith(color: kcInk300, fontSize: 14.5),
                errorStyle: kcCaptionStyle.copyWith(color: kcDanger),
                counterText: '',
                border: _border(kcInk200),
                enabledBorder: _border(kcInk200),
                focusedBorder: _border(kcPrimaryColor, width: 1.6),
                errorBorder: _border(kcDanger),
                focusedErrorBorder: _border(kcDanger, width: 1.6),
                errorMaxLines: 3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
