import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomProgress extends StatelessWidget {
  final Color color;
  final double size;
  final double strokeWidth;

  const CustomProgress({
    super.key,
    this.color = Colors.white,
    this.size = 24,
    this.strokeWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Platform.isIOS
          ? CupertinoActivityIndicator(color: color)
          : CircularProgressIndicator(
              color: color,
              strokeWidth: strokeWidth,
            ),
    );
  }
}
