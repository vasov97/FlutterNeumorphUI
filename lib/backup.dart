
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
//       home: ClippedImageScreen(),
//     );
//   }
// }

// class ClippedImageScreen extends StatelessWidget {
//   const ClippedImageScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           ClipPath(
//             clipper: CustomWaveClipper(),
//             child: Image.network(
//               'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4', // Unsplash image
//               height: 350,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//           SizedBox(height: 20),
//           Text(
//             "Discover Ultimate Best Apartment",
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Text(
//               "Best Apartment redefines luxury living with its state-of-the-art amenities.",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey),
//             ),
//           ),
//           Spacer(),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.black,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 minimumSize: Size(double.infinity, 50),
//               ),
//               onPressed: () {},
//               child: Text("Let's Get Started",
//                   style: TextStyle(color: Colors.white)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class CustomWaveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.lineTo(0, size.height - 80);
//     path.quadraticBezierTo(
//         size.width / 4, size.height, size.width / 2, size.height - 50);
//     path.quadraticBezierTo(
//         3 * (size.width / 4), size.height - 100, size.width, size.height - 50);
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }
// import 'dart:math';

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
//       home: VolumeKnobScreen(),
//     );
//   }
// }

// class VolumeKnobScreen extends StatefulWidget {
//   const VolumeKnobScreen({super.key});

//   @override
//   _VolumeKnobScreenState createState() => _VolumeKnobScreenState();
// }

// class _VolumeKnobScreenState extends State<VolumeKnobScreen> {
//   double _angle = 0; // Angle for rotation
//   double _volume = 0.5; // Volume level (0.0 - 1.0)

//   void _onPanUpdate(DragUpdateDetails details) {
//     setState(() {
//       final offset = details.localPosition - Offset(100, 100);
//       final newAngle = atan2(offset.dy, offset.dx) * 180 / pi;

//       _angle = newAngle.clamp(-135, 135);
//       _volume = (_angle + 135) / 270; // Normalize volume to 0-1 range
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF1C1F26),
//       body: Center(
//         child: GestureDetector(
//           onPanUpdate: _onPanUpdate,
//           child: CustomPaint(
//             size: Size(200, 200),
//             painter: VolumeKnobPainter(_angle, _volume),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class VolumeKnobPainter extends CustomPainter {
//   final double angle;
//   final double volume;

//   VolumeKnobPainter(this.angle, this.volume);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = size.center(Offset.zero);
//     final radius = size.width / 2;

//     final gradient = SweepGradient(
//       startAngle: pi / 6,
//       endAngle: 3 * pi / 2,
//       colors: [
//         const Color.fromARGB(255, 78, 138, 243).withOpacity(volume),
//         Colors.cyanAccent.withOpacity(volume),
//         Colors.tealAccent.withOpacity(volume),
//       ],
//       stops: [0.0, volume, volume + 0.05],
//     );

//     final progressPaint = Paint()
//       ..shader =
//           gradient.createShader(Rect.fromCircle(center: center, radius: radius))
//       ..strokeCap = StrokeCap.round
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 8;

//     final knobPaint = Paint()
//       ..color = Color(0xFF2A2D37)
//       ..style = PaintingStyle.fill;

//     final shadowPaint = Paint()
//       ..color = Colors.black.withOpacity(0.3)
//       ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10);

//     final notchPaint = Paint()
//       ..color = Colors.black.withOpacity(0.5)
//       ..style = PaintingStyle.fill;

//     // Draw progress arc with dynamic opacity
//     canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 10),
//         -pi / 2, volume * 2 * pi, false, progressPaint);

//     // Draw neumorphic shadow
//     canvas.drawCircle(center, radius - 15, shadowPaint);

//     // Draw the knob
//     canvas.drawCircle(center, radius - 15, knobPaint);

//     // Draw notch indicator
//     final notchRadius = radius - 30;
//     final notchOffset = Offset(
//       center.dx + notchRadius * cos((angle + 135) * pi / 180),
//       center.dy + notchRadius * sin((angle + 135) * pi / 180),
//     );
//     canvas.drawCircle(notchOffset, 8, notchPaint);
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => true;
// }
// import 'dart:math';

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
//       home: VolumeKnobScreen(),
//     );
//   }
// }

// class VolumeKnobScreen extends StatefulWidget {
//   const VolumeKnobScreen({super.key});

//   @override
//   _VolumeKnobScreenState createState() => _VolumeKnobScreenState();
// }

// class _VolumeKnobScreenState extends State<VolumeKnobScreen> {
//   double _angle = 0; // Angle for rotation
//   double _volume = 0.5; // Volume level (0.0 - 1.0)

//   void _onPanUpdate(DragUpdateDetails details) {
//     setState(() {
//       final offset = details.localPosition - Offset(100, 100);
//       final newAngle = atan2(offset.dy, offset.dx) * 180 / pi;

//       _angle = newAngle.clamp(-135, 135);
//       _volume = (_angle + 135) / 270; // Normalize volume to 0-1 range
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF1C1F26),
//       body: Center(
//         child: GestureDetector(
//           onPanUpdate: _onPanUpdate,
//           child: CustomPaint(
//             size: Size(200, 200),
//             painter: VolumeKnobPainter(_angle, _volume),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class VolumeKnobPainter extends CustomPainter {
//   final double angle;
//   final double volume;

//   VolumeKnobPainter(this.angle, this.volume);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = size.center(Offset.zero);
//     final radius = size.width / 2;

//     final gradient = SweepGradient(
//       startAngle: -pi / 2,
//       endAngle: 3 * pi / 2,
//       colors: [
//         const Color.fromARGB(255, 68, 255, 246).withOpacity(volume),
//         Colors.cyanAccent.withOpacity(volume),
//         Colors.tealAccent.withOpacity(volume),
//       ],
//       stops: [0.0, 0.5, 1.0], // Ensure smooth transition
//     );

//     final progressPaint = Paint()
//       ..shader =
//           gradient.createShader(Rect.fromCircle(center: center, radius: radius))
//       ..strokeCap = StrokeCap.round
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 8;

//     final knobPaint = Paint()
//       ..color = Color(0xFF2A2D37)
//       ..style = PaintingStyle.fill;

//     final shadowPaint = Paint()
//       ..color = Colors.black.withOpacity(0.3)
//       ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10);

//     final notchPaint = Paint()
//       ..color = Colors.black.withOpacity(0.5)
//       ..style = PaintingStyle.fill;

//     // Draw progress arc with dynamic opacity
//     canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 10),
//         -pi / 2, volume * 2 * pi, false, progressPaint);

//     // Draw neumorphic shadow
//     canvas.drawCircle(center, radius - 15, shadowPaint);

//     // Draw the knob
//     canvas.drawCircle(center, radius - 15, knobPaint);

//     // Draw notch indicator
//     final notchRadius = radius - 30;
//     final notchOffset = Offset(
//       center.dx + notchRadius * cos((angle + 135) * pi / 180),
//       center.dy + notchRadius * sin((angle + 135) * pi / 180),
//     );
//     canvas.drawCircle(notchOffset, 8, notchPaint);
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => true;
// }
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
//       home: NeumorphicDashboard(),
//     );
//   }
// }

// class NeumorphicDashboard extends StatefulWidget {
//   const NeumorphicDashboard({super.key});

//   @override
//   _NeumorphicDashboardState createState() => _NeumorphicDashboardState();
// }

// class _NeumorphicDashboardState extends State<NeumorphicDashboard> {
//   final Map<String, bool> _cardStates = {
//     "Lights": false,
//     "Temperature": false,
//     "Security": false,
//     "Music": false,
//     "TV": false,
//     "Garage": false,
//   };

//   void _toggleCardState(String title) {
//     setState(() {
//       _cardStates[title] = !_cardStates[title]!;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFEFF3F6), // Light neumorphic background
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Text(
//                 "Smart Home",
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey[800],
//                 ),
//               ),
//             ),
//             Expanded(
//               child: GridView.count(
//                 padding: EdgeInsets.symmetric(horizontal: 20),
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 20,
//                 mainAxisSpacing: 20,
//                 children: _cardStates.keys.map((title) {
//                   return GestureDetector(
//                     onTap: () => _toggleCardState(title),
//                     child: NeumorphicCard(
//                       icon: _getIcon(title),
//                       title: title,
//                       status: _cardStates[title]! ? "Active" : "Inactive",
//                       isActive: _cardStates[title]!,
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   IconData _getIcon(String title) {
//     switch (title) {
//       case "Lights":
//         return Icons.lightbulb_outline;
//       case "Temperature":
//         return Icons.thermostat;
//       case "Security":
//         return Icons.lock_outline;
//       case "Music":
//         return Icons.music_note;
//       case "TV":
//         return Icons.tv;
//       case "Garage":
//         return Icons.directions_car;
//       default:
//         return Icons.device_unknown;
//     }
//   }
// }

// class NeumorphicCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String status;
//   final bool isActive;

//   const NeumorphicCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.status,
//     required this.isActive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Color(0xFFEFF3F6), // Keep background color consistent
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: isActive
//             ? [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.2),
//                   offset: Offset(6, 6),
//                   blurRadius: 10,
//                   spreadRadius: 1,
//                 ),
//                 BoxShadow(
//                   color: Colors.white.withOpacity(0.8),
//                   offset: Offset(-4, -4),
//                   blurRadius: 10,
//                   spreadRadius: 1,
//                 ),
//               ]
//             : [
//                 BoxShadow(
//                   color: Colors.white,
//                   offset: Offset(-4, -4),
//                   blurRadius: 10,
//                 ),
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.15),
//                   offset: Offset(6, 6),
//                   blurRadius: 10,
//                 ),
//               ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon,
//               size: 40, color: isActive ? Colors.blueAccent : Colors.grey[700]),
//           SizedBox(height: 10),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: isActive ? Colors.blueAccent : Colors.grey[700],
//             ),
//           ),
//           SizedBox(height: 5),
//           Text(
//             status,
//             style: TextStyle(
//               fontSize: 18,
//               color: isActive ? Colors.blueAccent : Colors.blueAccent,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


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
//       home: NeumorphicDashboard(),
//     );
//   }
// }

// class NeumorphicDashboard extends StatefulWidget {
//   const NeumorphicDashboard({super.key});

//   @override
//   _NeumorphicDashboardState createState() => _NeumorphicDashboardState();
// }

// class _NeumorphicDashboardState extends State<NeumorphicDashboard> {
//   final Map<String, bool> _cardStates = {
//     "Lights": false,
//     "Temperature": false,
//     "Security": false,
//     "Music": false,
//     "TV": false,
//     "Garage": false,
//   };

//   void _toggleCardState(String title) {
//     setState(() {
//       _cardStates[title] = !_cardStates[title]!;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFEFF3F6), // Light neumorphic background
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Text(
//                 "Smart Home",
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey[800],
//                 ),
//               ),
//             ),
//             Expanded(
//               child: GridView.count(
//                 padding: EdgeInsets.symmetric(horizontal: 20),
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 20,
//                 mainAxisSpacing: 20,
//                 children: _cardStates.keys.map((title) {
//                   return GestureDetector(
//                     onTap: () => _toggleCardState(title),
//                     child: NeumorphicCard(
//                       icon: _getIcon(title),
//                       title: title,
//                       status: _cardStates[title]! ? "Active" : "Inactive",
//                       isActive: _cardStates[title]!,
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   IconData _getIcon(String title) {
//     switch (title) {
//       case "Lights":
//         return Icons.lightbulb_outline;
//       case "Temperature":
//         return Icons.thermostat;
//       case "Security":
//         return Icons.lock_outline;
//       case "Music":
//         return Icons.music_note;
//       case "TV":
//         return Icons.tv;
//       case "Garage":
//         return Icons.directions_car;
//       default:
//         return Icons.device_unknown;
//     }
//   }
// }

// class NeumorphicCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String status;
//   final bool isActive;

//   const NeumorphicCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.status,
//     required this.isActive,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Color(0xFFEFF3F6), // Keep background color consistent
//         borderRadius: BorderRadius.circular(20),
//         border: isActive
//             ? Border.all(color: Colors.blueAccent, width: 3)
//             : null, // Add blue border when active
//         boxShadow: [
//           BoxShadow(
//             color: Colors.white,
//             offset: Offset(-4, -4),
//             blurRadius: 10,
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.15),
//             offset: Offset(6, 6),
//             blurRadius: 10,
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon,
//               size: 40, color: isActive ? Colors.blueAccent : Colors.grey[700]),
//           SizedBox(height: 10),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: isActive ? Colors.blueAccent : Colors.grey[700],
//             ),
//           ),
//           SizedBox(height: 5),
//           Text(
//             status,
//             style: TextStyle(
//               fontSize: 18,
//               color: isActive ? Colors.blueAccent : Colors.blueAccent,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }