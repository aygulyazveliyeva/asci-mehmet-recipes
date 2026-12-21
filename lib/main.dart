
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MehmetinMutfagi());
}

class MehmetinMutfagi extends StatelessWidget {
  const MehmetinMutfagi({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
