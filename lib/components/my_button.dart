//import 'package:flutter/material.dart';

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {

  final String aMyLabel;
  final void Function()? onTapMy;
  final Color? aMyColor;

  const new({
    super.key,
    required this.aMyLabel,
    required this.onTapMy,
    required this.aMyColor
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapMy,
      child: Container(
        padding: const EdgeInsets.all(8),
        height: 40,
        width: 130,
        decoration: BoxDecoration(
          color: aMyColor,
          borderRadius: BorderRadius.circular(12)
        ),
        child: const Center(
          child: Text(aMyLabel,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            )),
        ),
      ),
    );
  }
}