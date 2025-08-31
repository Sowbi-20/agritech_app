// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';

// class LocationService {
//   Future<String?> getCityName() async {
//     try {
//       LocationPermission perm = await Geolocator.checkPermission();
//       if (perm == LocationPermission.denied) {
//         perm = await Geolocator.requestPermission();
//       }
//       if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
//         return null;
//       }

//       final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
//       final placemarks = await placemarkFromCoordinates(pos.latitude, pos.longitude);
//       if (placemarks.isNotEmpty) {
//         // locality = city, subAdministrativeArea sometimes has district
//         return placemarks.first.locality ?? placemarks.first.subAdministrativeArea;
//       }
//       return null;
//     } catch (_) {
//       return null;
//     }
//   }
// }

import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  Future<String?> getCityName() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }
      if (permission == LocationPermission.deniedForever) return null;

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low);

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) return placemarks[0].locality;

      return null;
    } catch (e) {
      print("Location error: $e");
      return null;
    }
  }
}
