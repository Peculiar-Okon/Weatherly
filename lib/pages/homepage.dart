// import '../view.dart';
// import '../core.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Weather App"),
//         actions: [
//           IconButton(
//             icon: Icon(
//               Theme.of(context).brightness == Brightness.light
//                   ? Icons.dark_mode
//                   : Icons.light_mode,
//             ),
//             onPressed: () {
//               Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
//             },
//           ),
//         ],
//       ),
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           bool isWide = constraints.maxWidth >= 600;

//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               children: [
//                 // 🌤️ Centered Hero Section
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Weatherly",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 36,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.cyan,
//                       ),
//                     ),
//                     SizedBox(height: 6),
//                     Text(
//                       "Your personal guide to every forecast",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         // fontSize: 18,
//                         color: Theme.of(context).colorScheme.onBackground,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 32),

//                 // 🌦️ Cards Section
//                 Expanded(
//                   child: isWide
//                       ? GridView.count(
//                           crossAxisCount: 2,
//                           crossAxisSpacing: 16,
//                           mainAxisSpacing: 16,
//                           childAspectRatio: 1.2,
//                           children: _buildFeatureCards(context),
//                         )
//                       : ListView(
//                           children: _buildFeatureCards(context)
//                               .map((card) => Padding(
//                                     padding:
//                                         const EdgeInsets.symmetric(vertical: 8),
//                                     child: card,
//                                   ))
//                               .toList(),
//                         ),
//                 ),

//                 const SizedBox(height: 18),

//                 // 🌈 Get Started Button
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.pushNamed(context, '/homepage');
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.cyan,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 32, vertical: 14),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12)),
//                   ),
//                   child: const Text(
//                     "Get Started",
//                     style: TextStyle(fontSize: 18, color: Colors.white),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // 🌟 Cards builder
//   List<Widget> _buildFeatureCards(BuildContext context) {
//     return [
//       _buildInfoCard(
//         context: context,
//         icon: Icons.cloud_outlined,
//         title: "Real-time Weather",
//         content:
//             "Stay updated with accurate, live weather data for your exact location.",
//       ),
//       _buildInfoCard(
//         context: context,
//         icon: Icons.map_outlined,
//         title: "Location Detection",
//         content:
//             "Automatically detects where you are and gives you the local forecast.",
//       ),
//       _buildInfoCard(
//         context: context,
//         icon: Icons.trending_up,
//         title: "Forecast Insights",
//         content:
//             "Get a 7-day weather forecast to plan your week smartly and confidently.",
//       ),
//       _buildInfoCard(
//         context: context,
//         icon: Icons.notifications_active_outlined,
//         title: "Weather Alerts",
//         content:
//             "Receive instant notifications about sudden weather changes or warnings.",
//       ),
//     ];
//   }



//   Widget _buildInfoCard({
//   required BuildContext context,
//   required IconData icon,
//   required String title,
//   required String content,
// }) {
//   return Card(
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//     elevation: 4,
//       shadowColor: Theme.of(context).brightness == Brightness.dark
//       ? Colors.cyan.withOpacity(0.4) // soft cyan glow in dark mode
//       : Colors.black26, // normal soft black shadow in light mode
//     child: Padding(
//       padding: const EdgeInsets.all(18.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 36, color: Colors.cyan),
//           const SizedBox(height: 10),
//           Text(
//             title,
//             style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).colorScheme.onBackground,
//                 ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             content,
//             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   color: Theme.of(context).brightness == Brightness.light
//                       ? Colors.black54
//                       : Colors.white70,
//                 ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// }


import '../view.dart';
import '../core.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isWide = constraints.maxWidth >= 600;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // 🌤️ Hero Section
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Weatherly",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.cyan,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Your personal guide to every forecast",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Theme.of(context).colorScheme.onBackground,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // 🌦️ Cards Section
                  isWide
                      ? GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.2,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          children: _buildFeatureCards(context),
                        )
                      : Column(
                          children: _buildFeatureCards(context)
                              .map(
                                (card) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: card,
                                ),
                              )
                              .toList(),
                        ),

                  const SizedBox(height: 24),

                  // 🌈 Get Started Button
                  ElevatedButton(
                    onPressed: () {
                          Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SignupPage()),
    );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).brightness ==
                              Brightness.light
                          ? Colors.cyan
                          : Colors.cyanAccent.shade700,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Get Started",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // 🌟 Cards builder
  List<Widget> _buildFeatureCards(BuildContext context) {
    return [
      _buildInfoCard(
        context: context,
        icon: Icons.cloud_outlined,
        title: "Real-time Weather",
        content:
            "Stay updated with accurate, live weather data for your exact location.",
      ),
      _buildInfoCard(
        context: context,
        icon: Icons.map_outlined,
        title: "Location Detection",
        content:
            "Automatically detects where you are and gives you the local forecast.",
      ),
      _buildInfoCard(
        context: context,
        icon: Icons.trending_up,
        title: "Forecast Insights",
        content:
            "Get a time to time weather forecast to plan your day smartly and confidently.",
      ),
      _buildInfoCard(
  context: context,
  icon: Icons.map_outlined,
  title: "Simple Search",
  content: "Easily search any city to get accurate weather updates.",
),
    ];
  }

  Widget _buildInfoCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      shadowColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.cyan.withOpacity(0.4) // soft cyan glow in dark mode
          : Colors.black26, // soft shadow in light mode
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 36, color: Colors.cyan),
            const SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.black54
                        : Colors.white70,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}


