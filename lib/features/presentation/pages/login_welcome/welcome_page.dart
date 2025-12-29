import 'package:flutter/material.dart';
import 'package:parity_cube_project/common_Utils/common_dashbaord.dart';
import 'package:parity_cube_project/common_Utils/common_widget.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {

      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => CommonDashboard()),
        );
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/top_wave_img.png',
              width: size.width,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: size.height * 0.38,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/welcome_main_img.png',
              height: size.height * 0.4,
              fit: BoxFit.contain,
            ),
          ),

          Positioned(
            bottom: size.height * 0.65,
            left: 24,
            right: 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Welcome!",
                  style: CommonWidget.appTextStyle(
                    fontSize: 30,
                    color: Color(0xFF1976D2),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Driving Impactful Performance!",
                  style: CommonWidget.appTextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
