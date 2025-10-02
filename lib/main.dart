import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool clicou = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: InkWell(
            onTap: () {
              setState(() {
                clicou = !clicou;
              });
            },
            child: AnimatedAlign(
              duration: const Duration(seconds: 3),
              curve: Curves.easeInOutBack,
              alignment: clicou ? Alignment.bottomRight : Alignment.topLeft,
              child: AnimatedContainer(
                duration: const Duration(seconds: 3),
                curve: Curves.easeInBack,
                width: clicou ? 200 : 100,
                height: clicou ? 200 : 100,
                decoration: BoxDecoration(
                  color: clicou ? Colors.blue : Colors.red,
                  borderRadius: BorderRadius.circular(clicou ? 0 : 50),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
