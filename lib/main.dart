// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark().copyWith(
//         scaffoldBackgroundColor: Color(0xFF191C1E),
//       ),
//       home: MusicPlayerScreen(),
//     );
//   }
// }

// class MusicPlayerScreen extends StatelessWidget {
//   const MusicPlayerScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           SizedBox(height: 40),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _concaveNeumorphicButton(Icons.arrow_back),
//                 Text("PLAYING NOW", style: TextStyle(color: Colors.white54)),
//                 _concaveNeumorphicButton(Icons.menu),
//               ],
//             ),
//           ),
//           SizedBox(height: 30),
//           _concaveNeumorphicCircleAvatar(),
//           SizedBox(height: 20),
//           Text("Low Life",
//               style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold)),
//           Text("Future ft. The Weeknd", style: TextStyle(color: Colors.grey)),
//           SizedBox(height: 20),
//           _concaveProgressBar(),
//           SizedBox(height: 30),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _concaveNeumorphicButton(Icons.skip_previous),
//               SizedBox(width: 20),
//               _concaveNeumorphicButton(Icons.play_arrow,
//                   color: Colors.orange, isHighlighted: true),
//               SizedBox(width: 20),
//               _concaveNeumorphicButton(Icons.skip_next),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// Widget _concaveProgressBar() {
//   return Padding(
//     padding: EdgeInsets.symmetric(horizontal: 30),
//     child: Stack(
//       children: [
//         Container(
//           height: 6,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             color: Colors.grey[800],
//             boxShadow: [
//               BoxShadow(
//                   color: Colors.black54, blurRadius: 8, offset: Offset(4, 4)),
//               BoxShadow(
//                   color: Colors.white24, blurRadius: 8, offset: Offset(-4, -4)),
//             ],
//           ),
//         ),
//         Positioned(
//           left: 0,
//           child: Container(
//             height: 6,
//             width: 150,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               gradient: LinearGradient(
//                 colors: [Colors.deepOrange, Colors.orangeAccent],
//               ),
//               boxShadow: [
//                 BoxShadow(
//                     color: Colors.white24, blurRadius: 8, offset: Offset(2, 2)),
//                 BoxShadow(
//                     color: Colors.black54,
//                     blurRadius: 8,
//                     offset: Offset(-2, -2)),
//               ],
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

// Widget _concaveNeumorphicButton(IconData icon,
//     {Color color = Colors.white, bool isHighlighted = false}) {
//   return Container(
//     decoration: BoxDecoration(
//       shape: BoxShape.circle,
//       color: Color(0xFF191C1E),
//       boxShadow: [
//         BoxShadow(color: Colors.white24, blurRadius: 10, offset: Offset(4, 4)),
//         BoxShadow(
//             color: Colors.black54, blurRadius: 10, offset: Offset(-4, -4)),
//       ],
//     ),
//     child: IconButton(
//       icon: Icon(icon, color: color),
//       onPressed: () {},
//     ),
//   );
// }

// Widget _concaveNeumorphicCircleAvatar() {
//   return Container(
//     decoration: BoxDecoration(
//       shape: BoxShape.circle,
//       boxShadow: [
//         BoxShadow(color: Colors.white24, blurRadius: 10, offset: Offset(4, 4)),
//         BoxShadow(
//             color: Colors.black54, blurRadius: 10, offset: Offset(-4, -4)),
//       ],
//     ),
//     child: CircleAvatar(
//       radius: 80,
//       backgroundImage: NetworkImage(
//           'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4'),
//     ),
//   );
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding
      .ensureInitialized(); // ✅ Ensures everything is initialized

  // ✅ Change Status Bar Color
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor:
        Color.fromARGB(255, 49, 55, 58), // ✅ Background color of the status bar
    // statusBarIconBrightness: Brightness.light, // ✅ White icons
    statusBarBrightness: Brightness.dark, // For iOS: Light background
  ));
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor:
            Color(0xFF2E3236), // Lighter to darker gradient
      ),
      home: MusicPlayerScreen(),
    );
  }
}

class MusicPlayerScreen extends StatefulWidget {
  const MusicPlayerScreen({super.key});

  @override
  _MusicPlayerScreenState createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends State<MusicPlayerScreen> {
  bool isPlaying = false;
  double progress = 0.3; // Simulated progress percentage

  List<Map<String, String>> songs = [
    {"title": "Low Life", "artist": "Future ft. The Weeknd"},
    {"title": "Xanny Family", "artist": "Future"},
    {"title": "Plastic Cupz", "artist": "The Weeknd"},
    {"title": "Ain't No Time", "artist": "Future"},
  ];
  //rgba(49,55,58,255) rgba(38,41,45,255) rgba(31,32,37,255)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 49, 55, 58),
              Color.fromARGB(255, 38, 41, 45),
              Color.fromARGB(255, 31, 32, 37),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: _buildTopBar(),
            ),
            SizedBox(height: 30),
            _concaveNeumorphicCircleAvatar(),
            SizedBox(height: 20),
            Text("Low Life",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            Text("Future ft. The Weeknd", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            _buildProgressBar(),
            SizedBox(height: 30),
            _buildMusicControls(),
            SizedBox(height: 30),
            _buildSongList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _concaveNeumorphicButton(Icons.arrow_back),
          Text("PLAYING NOW", style: TextStyle(color: Colors.white54)),
          _concaveNeumorphicButton(Icons.menu),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey[800],
              boxShadow: [
                BoxShadow(
                    color: Colors.black54, blurRadius: 8, offset: Offset(4, 4)),
                BoxShadow(
                    color: Colors.white24,
                    blurRadius: 8,
                    offset: Offset(-4, -4)),
              ],
            ),
          ),
          Container(
            height: 6,
            width: MediaQuery.of(context).size.width * progress,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                  colors: [Colors.deepOrange, Colors.orangeAccent]),
            ),
          ),
          Positioned(
            left: MediaQuery.of(context).size.width * progress - 8,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  progress +=
                      details.primaryDelta! / MediaQuery.of(context).size.width;
                  if (progress < 0) progress = 0;
                  if (progress > 1) progress = 1;
                });
              },
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.orangeAccent,
                  boxShadow: [BoxShadow(color: Colors.black38, blurRadius: 6)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMusicControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _concaveNeumorphicButton(Icons.skip_previous),
        SizedBox(width: 20),
        _concaveNeumorphicButton(
          isPlaying ? Icons.pause : Icons.play_arrow,
          color: isPlaying ? Colors.orange : Colors.white,
          isHighlighted: isPlaying,
          onPressed: () {
            setState(() {
              isPlaying = !isPlaying;
            });
          },
        ),
        SizedBox(width: 20),
        _concaveNeumorphicButton(Icons.skip_next),
      ],
    );
  }

  Widget _buildSongList() {
    return Expanded(
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemCount: songs.length,
        itemBuilder: (context, index) {
          return _neumorphicSongTile(
            songs[index]['title']!,
            songs[index]['artist']!,
            isSelected: index == 0, // Highlight currently playing song
          );
        },
      ),
    );
  }

  Widget _neumorphicSongTile(String title, String artist,
      {bool isSelected = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFF2E3236),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black54, blurRadius: 8, offset: Offset(4, 4)),
            BoxShadow(
                color: Colors.white24, blurRadius: 8, offset: Offset(-4, -4)),
          ],
        ),
        child: ListTile(
          title: Text(title,
              style: TextStyle(
                  color: isSelected ? Colors.orange : Colors.white,
                  fontWeight: FontWeight.bold)),
          subtitle: Text(artist, style: TextStyle(color: Colors.grey)),
          trailing: isSelected
              ? Icon(Icons.play_arrow, color: Colors.orange)
              : Icon(Icons.more_vert, color: Colors.grey),
          onTap: () {
            setState(() {
              // Select the tapped song
            });
          },
        ),
      ),
    );
  }
}

Widget _concaveNeumorphicButton(IconData icon,
    {Color color = Colors.white,
    bool isHighlighted = false,
    VoidCallback? onPressed}) {
  return Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0xFF191C1E),
      boxShadow: [
        BoxShadow(
          color: Colors.white24,
          blurRadius: 8,
          offset: Offset(4, 4),
        ),
        BoxShadow(
          color: Colors.black54,
          blurRadius: 8,
          offset: Offset(-4, -4),
        ),
      ],
    ),
    child: IconButton(
      icon: Icon(icon, color: color),
      onPressed: onPressed ?? () {},
    ),
  );
}

Widget _concaveNeumorphicCircleAvatar() {
  return Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.black, // Outer black border
      boxShadow: [
        BoxShadow(color: Colors.white24, blurRadius: 10, offset: Offset(4, 4)),
        BoxShadow(
            color: Colors.black54, blurRadius: 10, offset: Offset(-4, -4)),
      ],
    ),
    padding: EdgeInsets.all(6), // Creates the black border effect
    child: CircleAvatar(
      radius: 80,
      backgroundColor: Color(0xFF191C1E), // Matches neumorphic background
      backgroundImage: NetworkImage(
          'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4'),
    ),
  );
}
