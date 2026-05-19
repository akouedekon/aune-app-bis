import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/widgets/custom_progress.dart';
import 'package:flutter/material.dart';

class AppMaterialButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final String? text;
  final Widget? child;
  final Widget? leading;
  final MainAxisAlignment leadingAlignment;
  final Widget? trailing;
  final MainAxisAlignment trailingAlignment;
  final String identifier;
  final bool isLoading;
  final double? minWidth;
  final bool autoResize;
  final bool rounded;
  final double height;
  final bool disabled;

  AppMaterialButton({
    super.key,
    this.onPressed,
    this.backgroundColor = kcPrimaryColor,
    this.foregroundColor = Colors.white,
    this.text,
    this.child,
    this.leading,
    this.leadingAlignment = MainAxisAlignment.start,
    this.trailing,
    this.trailingAlignment = MainAxisAlignment.end,
    required this.identifier,
    this.isLoading = false,
    this.minWidth,
    this.autoResize = false,
    this.rounded = false,
    this.height = 48,
    this.disabled = false,
  }) {
    assert(text != null || child != null);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return Opacity(
        opacity: disabled ? 0.3 : 1.0,
        child: Semantics(
          identifier: identifier,
          button: true,
          child: MaterialButton(
            onPressed: disabled ? null : onPressed,
            disabledColor: backgroundColor,
            color: backgroundColor,
            minWidth: minWidth ?? (autoResize ? 0 : constraints.maxWidth),
            height: height,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(rounded ? 50 : 5)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: autoResize ? MainAxisSize.min : MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (autoResize && leading == null) ...[
                  const SizedBox.shrink(),
                ] else ...[
                  Flexible(
                    child: Row(
                      mainAxisAlignment: leadingAlignment,
                      mainAxisSize:
                          autoResize ? MainAxisSize.min : MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        leading ?? const SizedBox(),
                      ],
                    ),
                  ),
                ],
                Flexible(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize:
                        autoResize ? MainAxisSize.min : MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (isLoading) ...[
                        CustomProgress(),
                      ],
                      if (!isLoading) ...[
                        if (child != null) ...[
                          child!,
                        ],
                        if (text != null) ...[
                          Flexible(
                            child: Text(
                              text!,
                              style: kcBodyBoldStyle.copyWith(
                                  color: foregroundColor, fontSize: 15),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ]
                      ],
                    ],
                  ),
                ),
                if (autoResize && trailing == null) ...[
                  const SizedBox.shrink(),
                ] else ...[
                  Flexible(
                    child: Row(
                      mainAxisAlignment: trailingAlignment,
                      mainAxisSize:
                          autoResize ? MainAxisSize.min : MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        trailing ?? const SizedBox(),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    });
  }
}
