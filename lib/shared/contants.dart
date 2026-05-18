import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> customScackbbar(
  BuildContext context, {
  String? text,
  Color? color = Colors.green,
}) {
  return ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(backgroundColor: color, content: Text(text ?? '')));
}
