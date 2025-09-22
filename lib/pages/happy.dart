import 'package:flutter/material.dart';
import 'package:shrutiranga/pages/signinpage.dart';
import 'package:shrutiranga/pages/thehappinessproject.dart';
import 'package:shrutiranga/pages/thehappinessproject.dart';

class HappyPage extends StatefulWidget {
  const HappyPage({super.key});

  @override
  State<HappyPage> createState() => _HappyPageState();
}

class _HappyPageState extends State<HappyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("image/image.jpg", fit: BoxFit.cover),
          ),
          Positioned(
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            ),
          ),

          Positioned(
            right: 5,
            top: 3,
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SigninPage()),
                );
              },
              icon: const Icon(Icons.logout, color: Colors.white),
            ),
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: 20),
                Text(
                  "Your happiness is like sunshine 🌿. Let's add a story that makes it even brighter.",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 40),
                Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 3, 58, 154),
                        foregroundColor: Colors.white,
                        minimumSize: Size(100, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Happiness()),
                        );
                      },
                      child: Text(
                        "The Happiness Project",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
