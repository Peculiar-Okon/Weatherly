
// import '../core.dart';
// import '../view.dart';

// class WeatherMainPage extends StatefulWidget {
//   const WeatherMainPage({super.key});

//   @override
//   State<WeatherMainPage> createState() => _WeatherMainPageState();
// }

// class _WeatherMainPageState extends State<WeatherMainPage> {
//   // controller for search bar
//   final TextEditingController _searchController = TextEditingController();

//   // 🌤 Weather variables
//   String _location = "—";
//   String _temp = "--°C";
//   String _condition = "—";
//   String _feelsLike = "Feels like --°C";
//   String _humidity = "--%";
//   String _wind = "-- km/h";
//   String _pressure = "-- hPa";
//   String _sunrise = "--:--";

//   final WeatherService _weatherService = WeatherService();

//   // 📡 Fetch weather function
//   Future<void> _fetchWeather(String city) async {
//     if (city.isEmpty) return;

//     final data = await _weatherService.fetchWeather(city);
//     if (data == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to fetch weather data.")),
//       );
//       return;
//     }

//     final main = data['main'];
//     final weather = data['weather'][0];
//     final wind = data['wind'];
//     final sys = data['sys'];

//     setState(() {
//       _location = "${data['name']}, ${data['sys']['country']}";
//       _temp = "${main['temp'].round()}°C";
//       _condition = weather['main'];
//       _feelsLike = "Feels like ${main['feels_like'].round()}°C";
//       _humidity = "${main['humidity']}%";
//       _wind = "${wind['speed']} km/h";
//       _pressure = "${main['pressure']} hPa";

//       final sunriseMillis = (sys['sunrise'] as int) * 1000;
//       final sunriseTime = DateTime.fromMillisecondsSinceEpoch(sunriseMillis);
//       final formatted = "${sunriseTime.hour}:${sunriseTime.minute.toString().padLeft(2, '0')}";
//       _sunrise = formatted;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Main Page"), centerTitle: true),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Step 1: Search Bar
//             _buildSearchBar(context),
//             const SizedBox(height: 24),

//             // Step 2: Current Weather Hero Card
//             _buildCurrentWeather(context),
//             const SizedBox(height: 24),

//             // Step 3: Forecast
//             Text(
//               "Forecast",
//               style: Theme.of(
//                 context,
//               ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//             _buildForecastRow(context),
//             const SizedBox(height: 24),

//             // 🌡️ Step 4: Extra Details
//             Text(
//               "Extra Details",
//               style: Theme.of(
//                 context,
//               ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//             _buildExtraDetails(context),
//           ],
//         ),
//       ),
//     );
//   }

//   // -----------------------------
//   // 🔍 Search Bar
//   // -----------------------------
//   Widget _buildSearchBar(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           flex: 7,
//           child: TextField(
//             controller: _searchController,
//             textInputAction: TextInputAction.search,
//             onSubmitted: (value) {
//               _fetchWeather(value); // 🌤 fetch when search is submitted
//             },
//             decoration: InputDecoration(
//               hintText: 'Search city (e.g. Lagos)',
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Theme.of(context).brightness == Brightness.dark
//                   ? Colors.white.withOpacity(0.06)
//                   : Colors.grey[100],
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           flex: 3,
//           child: LocationButton(
//             onCityDetected: (city) {
//               debugPrint("Detected city: $city");
//               _searchController.text = city;
//               _fetchWeather(city); // 🌍 auto-fetch when location is detected
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   // -----------------------------
//   // ☀️ Current Weather Card
//   // -----------------------------
//   Widget _buildCurrentWeather(BuildContext context) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 6,
//       shadowColor: Theme.of(context).brightness == Brightness.dark
//           ? Colors.cyanAccent.withOpacity(0.25)
//           : Colors.black26,
//       child: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Row(
//           children: [
//             Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(Icons.wb_cloudy, size: 48, color: Colors.cyan),
//                 const SizedBox(height: 8),
//                 Text(
//                   _condition,
//                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.onBackground,
//                       ),
//                 ),
//               ],
//             ),
//             const SizedBox(width: 20),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     _location,
//                     style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     _temp,
//                     style: Theme.of(context).textTheme.headlineLarge?.copyWith(
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                         ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     _feelsLike,
//                     style: Theme.of(context).textTheme.bodyMedium,
//                   ),
//                 ],
//               ),
//             ),
//             IconButton(
//               icon: const Icon(Icons.refresh),
//               onPressed: () {
//                 _fetchWeather(_searchController.text);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // -----------------------------
//   // 🌦️ Forecast Row
//   // -----------------------------
//   Widget _buildForecastRow(BuildContext context) {
//     final forecast = [
//       {'label': 'Now', 'icon': Icons.wb_sunny, 'temp': '28°'},
//       {'label': '3 PM', 'icon': Icons.cloud, 'temp': '29°'},
//       {'label': '6 PM', 'icon': Icons.cloud_queue, 'temp': '27°'},
//       {'label': '9 PM', 'icon': Icons.nights_stay, 'temp': '25°'},
//       {'label': 'Tue', 'icon': Icons.wb_sunny, 'temp': '30°'},
//     ];

//     return SizedBox(
//       height: 110,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemCount: forecast.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 12),
//         itemBuilder: (context, i) {
//           final item = forecast[i];
//           return SizedBox(
//             width: 100,
//             child: Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               elevation: 3,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 8,
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       item['icon'] as IconData,
//                       color: Colors.cyan,
//                       size: 28,
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       item['label'] as String,
//                       style: Theme.of(context).textTheme.bodyMedium,
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       item['temp'] as String,
//                       style: Theme.of(context).textTheme.titleMedium,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // -----------------------------
//   // 🌡️ Extra Details
//   // -----------------------------
//   Widget _buildExtraDetails(BuildContext context) {
//     final details = [
//       {'icon': Icons.water_drop, 'label': 'Humidity', 'value': _humidity},
//       {'icon': Icons.air, 'label': 'Wind', 'value': _wind},
//       {'icon': Icons.thermostat, 'label': 'Pressure', 'value': _pressure},
//       {'icon': Icons.wb_sunny_outlined, 'label': 'Sunrise', 'value': _sunrise},
//     ];

//     return Wrap(
//       spacing: 12,
//       runSpacing: 12,
//       children: details.map((d) {
//         return SizedBox(
//           width: 160,
//           child: Card(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             elevation: 2,
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
//               child: Row(
//                 children: [
//                   Icon(d['icon'] as IconData, color: Colors.cyan),
//                   const SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         d['label'] as String,
//                         style: Theme.of(context).textTheme.bodyMedium,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         d['value'] as String,
//                         style: Theme.of(context).textTheme.titleMedium,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }

import '../core.dart';
import '../view.dart';

class WeatherMainPage extends StatefulWidget {
  const WeatherMainPage({super.key});

  @override
  State<WeatherMainPage> createState() => _WeatherMainPageState();
}

class _WeatherMainPageState extends State<WeatherMainPage> {
  // controller for search bar
  final TextEditingController _searchController = TextEditingController();

  // 🌤 Weather variables
  String _location = "—";
  String _temp = "--°C";
  String _condition = "—";
  String _feelsLike = "Feels like --°C";
  String _humidity = "--%";
  String _wind = "-- km/h";
  String _pressure = "-- hPa";
  String _sunrise = "--:--";

  // 🌦 Forecast list
  List<Map<String, dynamic>> _forecastList = [];

  final WeatherService _weatherService = WeatherService();

  // 📡 Fetch weather function
  Future<void> _fetchWeather(String city) async {
    if (city.isEmpty) return;

    final data = await _weatherService.fetchWeather(city);
    final forecastData = await _weatherService.fetchForecast(city); // 👈 added

    if (data == null || forecastData == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch weather data.")),
      );
      return;
    }

    final main = data['main'];
    final weather = data['weather'][0];
    final wind = data['wind'];
    final sys = data['sys'];

    // ☀️ Update current weather
    setState(() {
      _location = "${data['name']}, ${data['sys']['country']}";
      _temp = "${main['temp'].round()}°C";
      _condition = weather['main'];
      _feelsLike = "Feels like ${main['feels_like'].round()}°C";
      _humidity = "${main['humidity']}%";
      _wind = "${wind['speed']} km/h";
      _pressure = "${main['pressure']} hPa";

      final sunriseMillis = (sys['sunrise'] as int) * 1000;
      final sunriseTime = DateTime.fromMillisecondsSinceEpoch(sunriseMillis);
      final formatted = "${sunriseTime.hour}:${sunriseTime.minute.toString().padLeft(2, '0')}";
      _sunrise = formatted;
    });

    // 🌦 Update forecast
    final List list = forecastData['list'];
    setState(() {
      _forecastList = list.take(5).map((item) {
        final time = DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000);
        final label = "${time.hour}:00";
        final temp = "${item['main']['temp'].round()}°";
        final condition = item['weather'][0]['main'];
        final icon = _getWeatherIcon(condition);
        return {
          'label': label,
          'icon': icon,
          'temp': temp,
        };
      }).toList();
    });
  }

  // ☁️ Simple icon mapper for conditions
  IconData _getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny;
      case 'clouds':
        return Icons.cloud;
      case 'rain':
        return Icons.grain;
      case 'thunderstorm':
        return Icons.flash_on;
      case 'snow':
        return Icons.ac_unit;
      default:
        return Icons.wb_cloudy;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Main Page"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(context),
            const SizedBox(height: 24),
            _buildCurrentWeather(context),
            const SizedBox(height: 24),
            Text(
              "Forecast",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            _buildForecastRow(context),
            const SizedBox(height: 24),
            Text(
              "Extra Details",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            _buildExtraDetails(context),
          ],
        ),
      ),
    );
  }

  // 🔍 Search Bar
  Widget _buildSearchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: TextField(
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: (value) {
              _fetchWeather(value);
            },
            decoration: InputDecoration(
              hintText: 'Search city (e.g. Lagos)',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white.withOpacity(0.06)
                  : Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 3,
          child: LocationButton(
            onCityDetected: (city) {
              _searchController.text = city;
              _fetchWeather(city);
            },
          ),
        ),
      ],
    );
  }

  // ☀️ Current Weather Card
  Widget _buildCurrentWeather(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      shadowColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.cyanAccent.withOpacity(0.25)
          : Colors.black26,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.wb_cloudy, size: 48, color: Colors.cyan),
                const SizedBox(height: 8),
                Text(
                  _condition,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onBackground,
                      ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _location,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _temp,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _feelsLike,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                _fetchWeather(_searchController.text);
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🌦️ Forecast Row
  Widget _buildForecastRow(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _forecastList.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final item = _forecastList[i];
          return SizedBox(
            width: 100,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      color: Colors.cyan,
                      size: 28,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['label'] as String,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['temp'] as String,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Extra Details
  Widget _buildExtraDetails(BuildContext context) {
    final details = [
      {'icon': Icons.water_drop, 'label': 'Humidity', 'value': _humidity},
      {'icon': Icons.air, 'label': 'Wind', 'value': _wind},
      {'icon': Icons.thermostat, 'label': 'Pressure', 'value': _pressure},
      {'icon': Icons.wb_sunny_outlined, 'label': 'Sunrise', 'value': _sunrise},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: details.map((d) {
        return SizedBox(
          width: 160,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              child: Row(
                children: [
                  Icon(d['icon'] as IconData, color: Colors.cyan),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d['label'] as String,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        d['value'] as String,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}







