import 'package:geolocator/geolocator.dart';
import 'package:app01_sem2/helpers/loc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:app01_sem2/pages/home.dart';
import 'package:app01_sem2/themes/dark_theme.dart';
import 'package:app01_sem2/themes/light_theme.dart';

void main() {
  runApp(const Placar());
}

class Placar extends StatefulWidget {
  const Placar({super.key});

  @override
  State<Placar> createState() => _PlacarState();
}

class _PlacarState extends State<Placar> {
  ThemeMode _themeMode = ThemeMode.light;

  void _trocarTema() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    print(getCurrentLocation());

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _themeMode,
      home: Contador(trocarTema: _trocarTema),
    );
  }
}