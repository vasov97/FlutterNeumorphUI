import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Neumorphic Calculator',
      themeMode: ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF1F3F6),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1C1C1E),
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String input = "";
  String output = "6.010";
  bool isDarkMode = false;

  void onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        input = "";
        output = "0";
      } else if (value == '=') {
        try {
          output = (double.parse(input)).toString();
        } catch (e) {
          output = "Error";
        }
      } else {
        input += value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? Color.fromARGB(255, 65, 77, 90)
          : const Color(0xFFF1F3F6),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.wb_sunny,
                      color: isDarkMode ? Colors.grey : Colors.red, size: 32),
                  Switch(
                    value: isDarkMode,
                    onChanged: (value) {
                      setState(() => isDarkMode = value);
                    },
                  ),
                  Icon(Icons.nightlight_round,
                      color: isDarkMode ? Colors.green : Colors.grey, size: 32),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    input,
                    maxLines: null,
                    style: TextStyle(
                      fontSize: 22.0,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.3,
                      //height: 1.4,
                      color: isDarkMode ? Colors.green : Colors.red,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    output,
                    maxLines: null,
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.green : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 540,
              child: GridView.count(
                shrinkWrap: true,
                crossAxisCount: 4,
                padding: const EdgeInsets.all(32),
                mainAxisSpacing: 16,
                crossAxisSpacing: 18,
                children: [
                  'sin',
                  'cos',
                  'tan',
                  '%',
                  'C',
                  '(',
                  ')',
                  '÷',
                  '7',
                  '8',
                  '9',
                  '×',
                  '4',
                  '5',
                  '6',
                  '-',
                  '1',
                  '2',
                  '3',
                  '+',
                  '0',
                  '.',
                  '=',
                  '⌫'
                ]
                    .map((e) => GestureDetector(
                          onTap: () => onButtonPressed(e),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? const Color.fromARGB(255, 65, 77, 90)
                                  : const Color(0xFFF1F3F6),
                              borderRadius: BorderRadius.circular(40),
                              boxShadow: [
                                BoxShadow(
                                  color: isDarkMode
                                      ? const Color.fromARGB(135, 126, 124, 124)
                                      : Colors.white,
                                  offset: const Offset(-3, -3),
                                  blurRadius: 6,
                                ),
                                BoxShadow(
                                  color: isDarkMode
                                      ? const Color.fromARGB(221, 31, 30, 30)
                                      : Colors.grey.shade500,
                                  offset: const Offset(3, 3),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                e,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: isDarkMode
                                      ? (e == 'C' || e == '=')
                                          ? Colors.green
                                          : Colors.white
                                      : (e == 'C' || e == '=')
                                          ? Colors.red
                                          : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
