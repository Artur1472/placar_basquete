import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Placar(),
  ));
}

class Placar extends StatefulWidget {
  const Placar({super.key});

  @override
  State<Placar> createState() => _PlacarState();
}

class _PlacarState extends State<Placar> {

  // Variáveis
  int pontos = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Placar de basquete'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Texto da pontuação

            Text('Pontuação: '),
            // Botão de adicionar 1 ponto
            GestureDetector(
              onTap: () {
                setState(() {
                  pontos++;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                height: 100,
                width: 100,
                child: Text('+1 ponto'),
              ),
            ),
            
            // Botão de adicionar 2 pontos

            // Botão de adicionar 3 pontos

            // Botão de zerar

          ],
        ),
      ),
    );
  }
}