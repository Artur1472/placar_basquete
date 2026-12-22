//import 'package:app01_sem2/main.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app01_sem2/components/app_bar.dart';
import 'package:app01_sem2/themes/dark_theme.dart';

class Contador extends StatefulWidget {
  const new({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {

  int pontos = 0;

  void lance_livre() {
    pontos ++;
  }

  void cesta_comum() {
    pontos +=2;
  }

  void cesta_de_3() {
    pontos +=2;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: Center(
        child: Text(
          'pontuação: '
        ),
      ),
    );
  }
}