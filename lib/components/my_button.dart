//import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {

  final String label_button;

  const new({
    super.key,
    required this.label_button
    
    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Column(
      Container(
      padding: const EdgeInsets.all(8),
      height: 40,
      width: 130,
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(this.label_button)
      ),)
      )
    );
  }
}