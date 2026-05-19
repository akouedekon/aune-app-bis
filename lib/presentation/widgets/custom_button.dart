import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/widgets/custom_progress.dart';
import 'package:flutter/material.dart';

/// A modern, animated, pill-shaped material button with primary / secondary /
/// ghost variants. Includes a subtle press-scale animation.
class AppMaterialButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final String? text;
  final Widget? child;
  final Widget? leading;
  final Widget? trailing;
  final String identifier;
  final bool isLoading;
  final double? minWidth;
  final bool autoResize;
  final bool rounded;
  final double height;
  final bool disabled;
  final bool elevated;
  final Gradient? gradient;
  final BorderSide? side;

  const AppMaterialButton({
    super.key,
    this.onPressed,
    this.backgroundColor = kcPrimaryColor,
    this.foregroundColor = kcWhite,
    this.text,
    this.child,
    this.leading,
    this.trailing,
    required this.identifier,
    this.isLoading = false,
    this.minWidth,
    this.autoResize = false,
    this.rounded = true,
    this.height = 54,
    this.disabled = false,
    this.elevated = false,
    this.gradient,
    this.side,
  }) : assert(text != null || child != null);

  /// Outlined / ghost variant
  factory AppMaterialButton.outlined({
    Key? key,
    required String identifier,
    VoidCallback? onPressed,
    String? text,
    Widget? child,
    Widget? leading,
    Widget? trailing,
    bool isLoading = false,
    bool disabled = false,
    double height = 54,
    Color borderColor = kcPrimaryColor,
    Color foregroundColor = kcPrimaryColor,
  }) {
    return AppMaterialButton(
      key: key,
      identifier: identifier,
      onPressed: onPressed,
      text: text,
      child: child,
      leading: leading,
      trailing: trailing,
      isLoading: isLoading,
      disabled: disabled,
      height: height,
      backgroundColor: Colors.transparent,
      foregroundColor: foregroundColor,
      side: BorderSide(color: borderColor, width: 1.4),
    );
  }

  @override
  State<AppMaterialButton> createState() => _AppMaterialButtonState();
}

class _AppMaterialButtonState extends State<AppMaterialButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (widget.disabled || widget.isLoading) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = widget.disabled || widget.isLoading;
    final BorderRadius radius =
        BorderRadius.circular(widget.rounded ? widget.height / 2 : 12);

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = widget.minWidth ??
            (widget.autoResize ? double.nan : constraints.maxWidth);

        return Semantics(
          identifier: widget.identifier,
          button: true,
          enabled: !isDisabled,
          child: GestureDetector(
            onTapDown: (_) => _setPressed(true),
            onTapCancel: () => _setPressed(false),
            onTapUp: (_) => _setPressed(false),
            onTap: isDisabled ? null : widget.onPressed,
            child: AnimatedScale(
              scale: _pressed ? 0.98 : 1.0,
              duration: const Duration(milliseconds: 120),
              curve: Curves.easeOut,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: widget.autoResize ? null : width,
                height: widget.height,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: widget.gradient == null
                      ? (isDisabled
                          ? widget.backgroundColor.withOpacity(0.5)
                          : widget.backgroundColor)
                      : null,
                  gradient: isDisabled ? null : widget.gradient,
                  borderRadius: radius,
                  border: widget.side != null
                      ? Border.fromBorderSide(widget.side!)
                      : null,
                  boxShadow: widget.elevated && !isDisabled
                      ? [
                          BoxShadow(
                            color: (widget.gradient != null
                                    ? kcPrimaryColor
                                    : widget.backgroundColor)
                                .withOpacity(_pressed ? 0.18 : 0.30),
                            blurRadius: _pressed ? 14 : 22,
                            offset: Offset(0, _pressed ? 6 : 12),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize:
                      widget.autoResize ? MainAxisSize.min : MainAxisSize.max,
                  children: [
                    if (widget.leading != null && !widget.isLoading) ...[
                      widget.leading!,
                      const SizedBox(width: 10),
                    ],
                    if (widget.isLoading)
                      const CustomProgress()
                    else if (widget.child != null)
                      widget.child!
                    else
                      Flexible(
                        child: Text(
                          widget.text!,
                          textAlign: TextAlign.center,
                          style: kcBodyBoldStyle.copyWith(
                            color: widget.foregroundColor,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    if (widget.trailing != null && !widget.isLoading) ...[
                      const SizedBox(width: 10),
                      widget.trailing!,
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
