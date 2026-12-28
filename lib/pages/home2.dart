//import 'package:app01_sem2/main.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app01_sem2/components/app_bar.dart';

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
    pontos ++;
  }

  void cestaComum() {
    pontos +=2;
  }

  void cestaDe3() {
    pontos +=3;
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
            GestureDetector(
              onTap: () {
                setState(() {
                  lanceLivre();
                });
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                height: 40,
                width: 130,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(12)
                ),
                child: const Center(
                  child: Text(
                    'Lance livre',
                  ),
                ),
              ),
            ),

            SizedBox(height: 10,),

            GestureDetector(
              onTap: () {
                setState(() {
                  cestaComum();
                });
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                height: 40,
                width: 130,
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.black,
                    width: 1,
                  )
                ),
                child: const Center(
                  child: Text(
                    'Cesta comum',
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            // Botão de adicionar 3 pontos
            GestureDetector(
              onTap: () {
                setState(() {
                  cestaDe3();
                });
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                height: 40,
                width: 130,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.black,
                    width: 1,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Cesta de 3'
                  ),
                ),
              ),
            ),
            SizedBox(height: 10,),

            // Botão de zerar
            GestureDetector(
              onTap: () {
                setState(() {
                  pontos = 0;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                height: 40,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.black,
                    width: 1,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Zerar'
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}