//import 'package:app01_sem2/main.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app01_sem2/components/app_bar.dart';
import 'package:app01_sem2/components/my_button.dart';
import 'package:app01_sem2/components/button_theme.dart';
import 'package:app01_sem2/helpers/loc.dart';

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

  int pontosA = 0;
  int pontosB = 0;
  String? _location;

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    try {
      final position = await getCurrentLocation();
      if (!mounted) return;

      setState(() {
        _location = position == null
            ? 'Localização não disponível'
            : 'Localização: ${position.latitude.toStringAsFixed(5)}, '
                '${position.longitude.toStringAsFixed(5)}';
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _location = error.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  void aumentarPontos(int quantidade, int time) {
    setState(() {
      if (time == 1) {
        pontosA += quantidade;
      } else if (time == 2) {
        pontosB += quantidade;
      }
    });
  }

  void zerar(int time) {
    setState(() {
      if (time == 1) {
        pontosA = 0;
      } else if (time == 2) {
        pontosB = 0;
      }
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
            Text(_location ?? 'Obtendo localização...'),
            const SizedBox(height: 15),
            
            //Time A
            Column(children: [

            Text('Time A'),
              // Texto da pontuação

            Text('Pontuação: $pontosA'),

            SizedBox(height: 10,),

            // Botão de adicionar 1 ponto
            AMyButton(aMyLabel: '1 ponto', onTapMy: () { aumentarPontos(1, 1); }, aMyColor: Colors.orange),
            SizedBox(height: 10),

            // Botão de adicionar 3 pontos
            AMyButton(aMyLabel: '2 pontos', onTapMy: () { aumentarPontos(2, 1); }, aMyColor: Colors.yellow),
            SizedBox(height: 10,),

            // Botão de zerar
            AMyButton(aMyLabel: '3 pontos', onTapMy: () { aumentarPontos(3, 1);}, aMyColor: Colors.green),
            SizedBox(height: 10,),

            // botão de zerar
            AMyButton(aMyLabel: 'Zerar', onTapMy: () {zerar(1);} , aMyColor: Colors.blue),

            ],),

            SizedBox(height: 15,),

            //Time B
            Column(children: [
            Text('Time B'),
                // Texto da pontuação

            Text('Pontuação: $pontosB'),

            SizedBox(height: 10,),

            // Botão de adicionar 1 ponto
            AMyButton(aMyLabel: '1 ponto', onTapMy: () { aumentarPontos(1, 2); }, aMyColor: Colors.orange),
            SizedBox(height: 10),

            // Botão de adicionar 3 pontos
            AMyButton(aMyLabel: '2 pontos', onTapMy: () { aumentarPontos(2, 2); }, aMyColor: Colors.yellow),
            SizedBox(height: 10,),

            // Botão de zerar
            AMyButton(aMyLabel: '3 pontos', onTapMy: () { aumentarPontos(3, 2);}, aMyColor: Colors.green),
            SizedBox(height: 10,),

            // botão de zerar
            AMyButton(aMyLabel: 'Zerar', onTapMy: () {zerar(2);} , aMyColor: Colors.blue),
            ],)
          ],
        ),
      ),
    );
  }
}