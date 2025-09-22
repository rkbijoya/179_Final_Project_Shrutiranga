import 'dart:async';
//import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter/material.dart';
import 'package:shrutiranga/pages/signinpage.dart';

class Startpage extends StatefulWidget {
  const Startpage({super.key});

  @override
  State<Startpage> createState() => _StartpageState();
}

class _StartpageState extends State<Startpage> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 10), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SigninPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;

    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              children: [
                SizedBox(height: height * 0.4),
                Text(
                  "Shrutiranga",
                  style: TextStyle(
                    color: Colors.indigo,
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                    fontStyle: FontStyle.normal,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Text(
                  "             -read what your heart needs",
                  style: TextStyle(
                    color: Colors.indigo,
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: height * 0.4),
                //SpinKitThreeBounce(color: Colors.indigo, size: 10.0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
