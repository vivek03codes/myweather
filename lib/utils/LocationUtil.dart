import 'package:location/location.dart';

Future<Map<String, double>> getUserLocation() async {
  Location location = Location();

  // Check if service is enabled
  bool serviceEnabled = await location.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await location.requestService();
    if (!serviceEnabled) {
      throw Exception("Location service disabled");
    }
  }

  // Check permission
  PermissionStatus permissionGranted = await location.hasPermission();
  if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = await location.requestPermission();
    if (permissionGranted != PermissionStatus.granted) {
      throw Exception("Location permission denied");
    }
  }

  // Fetch GPS coordinates
  LocationData locationData = await location.getLocation();

  return {
    "lat": locationData.latitude ?? 0.0,
    "lon": locationData.longitude ?? 0.0,
  };
}
