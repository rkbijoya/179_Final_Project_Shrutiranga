import 'package:flutter/material.dart';
import 'package:shrutiranga/pages/signinpage.dart';
import 'package:shrutiranga/pages/notepage.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shrutiranga/pages/pdf_viewer_page.dart';
import 'package:url_launcher/url_launcher.dart';

class Happiness extends StatefulWidget {
  const Happiness({super.key});

  @override
  State<Happiness> createState() => _HappinessState();
}

class _HappinessState extends State<Happiness> {
  final AudioPlayer _player = AudioPlayer();
  Future<void> _playAudio() async {
    try {
      await _player.play(
        UrlSource(
          "https://gcljwthmtyzoewodocwx.supabase.co/storage/v1/object/public/audio/the_happiness_project.mp3",
        ),
      );

      debugPrint("Audio started playing ✅");
    } catch (e) {
      debugPrint("Audio play error: $e");
    }
  }

  Future<void> _stopAudio() async {
    try {
      await _player.stop();
      debugPrint("Audio stopped ⏹️");
    } catch (e) {
      debugPrint("Audio stop error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("image/image.jpg", fit: BoxFit.cover),
          ),

          Positioned(
            top: 2,
            left: 3,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            ),
          ),
          Positioned(
            right: 3,
            top: 2,
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SigninPage()),
                );
              },
              icon: const Icon(Icons.logout, color: Colors.white),
            ),
          ),
          Center(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Welcome",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    const Padding(padding: EdgeInsets.all(10.0)),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 3, 58, 154),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(100, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final pdfPath = "assets/pdf/the_happiness_project.pdf";
                        final url = Uri.base.resolve(pdfPath).toString();
                        if (await canLaunchUrl(Uri.parse(url))) {
                          await launchUrl(Uri.parse(url));
                        }
                      },
                      child: const Text(
                        "Read the book",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(width: 10),
                    // Play Audio
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 3, 58, 154),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(100, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _playAudio,
                      child: const Text(
                        "Listen the book",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // Stop Audio
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.indigoAccent,
                        minimumSize: const Size(100, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _stopAudio,
                      child: const Text(
                        "Stop Audio",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Center(
            child: Column(
              children: [
                const SizedBox(height: 640),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NotePage()),
                    );
                  },
                  child: const Text(
                    "Write a review",
                    style: TextStyle(
                      fontStyle: FontStyle.normal,
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
