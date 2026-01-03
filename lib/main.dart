import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyWidget(),
    ),
  );
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  double opacity = 0.0;
  double size = 150.0; // initial size
  bool increasing = true;

  @override
  void initState() {
    super.initState();
    startAnimating();
  }

  void startAnimating() {
    Future.delayed(const Duration(milliseconds: 50), () {
      setState(() {
        if (increasing) {
          opacity += 0.02;
          size += 2; // gradually increase size
          if (opacity >= 1.0) {
            opacity = 1.0;
            increasing = false; // ab decrease start hoga
          }
        } else {
          opacity -= 0.02;
          size -= 2; // gradually decrease size
          if (opacity <= 0.0) {
            opacity = 0.0;
            increasing = true; // ab increase start hoga
          }
        }
      });

      startAnimating(); // continuous loop
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // optional: black background
      body: SafeArea(
        child: Center(
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 50),
            opacity: opacity,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 50),
              height: size,
              width: size,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
