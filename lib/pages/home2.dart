//import 'package:app01_sem2/main.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app01_sem2/components/app_bar.dart';
import 'package:app01_sem2/components/my_button.dart';
import 'package:app01_sem2/components/button_theme.dart';

//import 'package:app01_sem2/themes/dark_theme.dart';
//import 'package:app01_sem2/themes/light_theme.dart';

class Contador extends StatefulWidget {
  final VoidCallback trocarTema;

  const Contador({
    super.key,
    required this.trocarTema
    });

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {

  int pontos = 0;

  void lanceLivre() {
    setState(() {
      pontos ++;
    });
  }

  void cestaComum() {
    setState(() {
      pontos +=2;
    });
  }

  void cestaDe3() {
    setState(() {
      pontos +=3;
    });
  }

  void zerar() {
    setState(() {
      pontos = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      floatingActionButton: MyButton(
        trocarTema: widget.trocarTema,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Texto da pontuação

            Text('Pontuação: $pontos'),

            SizedBox(height: 10,),

            // Botão de adicionar 1 ponto
            AMyButton(aMyLabel: '1 ponto', onTapMy: lanceLivre, aMyColor: Colors.orange),
            SizedBox(height: 10),

            // Botão de adicionar 3 pontos
            AMyButton(aMyLabel: '2 pontos', onTapMy: cestaComum, aMyColor: Colors.yellow),
            SizedBox(height: 10,),

            // Botão de zerar
            AMyButton(aMyLabel: '3 pontos', onTapMy: cestaDe3, aMyColor: Colors.green),
            SizedBox(height: 10,),

            // botão de zerar
            AMyButton(aMyLabel: 'Zerar', onTapMy: zerar, aMyColor: Colors.blue),
          ],
        ),
      ),
    );
  }
}