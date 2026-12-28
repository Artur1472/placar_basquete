import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {

  final VoidCallback trocarTema;

  const MyButton({
    super.key,
    required this.trocarTema,

    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: trocarTema,
      child: Container(
        padding: EdgeInsets.all(8),
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Center(
          child: Icon(
            Theme.of(context).brightness == Brightness.dark
              ? Icons.light_mode
              : Icons.dark_mode,
            color: Colors.white,
          ),
        ),

      ),
    );
  }
}