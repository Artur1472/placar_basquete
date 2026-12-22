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

  void  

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

            Text('Pontuação: $pontos'),

            SizedBox(height: 10,),

            // Botão de adicionar 1 ponto
            GestureDetector(
              onTap: () {
                setState(() {
                  pontos++;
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
                  pontos += 2;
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

            SizedBox(height: 10,),

            // Botão de adicionar 3 pontos
            GestureDetector(
              onTap: () {
                setState(() {
                  pontos += 3;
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
              onTap: () => {
                setState(() {
                  pontos = 0;
                }),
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