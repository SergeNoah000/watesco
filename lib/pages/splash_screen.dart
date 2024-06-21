import 'package:flutter/material.dart';

import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    startAnimation(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFF81C784), // Couleur de fond verte
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  // Utilisez un Container avec bordure arrondie pour l'image
                  Container(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(
                          'lib/assets/eco.jpg',
                          width: 200,
                        ),
                      )),
                  const SizedBox(height: 15,),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future startAnimation(BuildContext context) async {
  await Future.delayed(const Duration(milliseconds: 5000));
  // Navigation to sign up
  Navigator.pushReplacement(context,
      MaterialPageRoute(
          builder: (context) => const LoginPage()));
}
