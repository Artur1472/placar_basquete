import 'package:geolocator/geolocator.dart';

Future<Position?> getCurrentLocation() async {
  final serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception('Ative o serviço de localização no dispositivo.');
  }

  var permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }

  if (permission == LocationPermission.denied) {
    throw Exception('Permissão de localização negada.');
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception(
      'Permissão negada permanentemente. Autorize nas configurações do aplicativo.',
    );
  }

  const settings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 100,
  );

  return Geolocator.getCurrentPosition(locationSettings: settings);
}