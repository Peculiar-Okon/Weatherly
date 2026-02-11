import 'core.dart';

class LocationButton extends StatelessWidget {
  final void Function(String city)? onCityDetected;

  const LocationButton({super.key, this.onCityDetected});

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permissions are permanently denied. Please enable them from settings.',
      );
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<String> _getCityFromCoordinates(double lat, double lon) async {
    final placemarks = await placemarkFromCoordinates(lat, lon);
    if (placemarks.isNotEmpty) {
      return placemarks.first.locality ?? 'Unknown';
    }
    return 'Unknown';
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () async {
        try {
          final pos = await _determinePosition();
          final city = await _getCityFromCoordinates(pos.latitude, pos.longitude);
          if (onCityDetected != null) onCityDetected!(city);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Location detected: $city')),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e')),
          );
        }
      },
      icon: const Icon(Icons.my_location),
      label: const Text("Use My Location"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
