import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("The Happiness Project")),
      body: kIsWeb
          ? Center(
              child: ElevatedButton(
                onPressed: () {
                  final pdfUrl = Uri.base.resolve(
                    "assets/pdf/the_happiness_project.pdf",
                  );
                  launchUrl(pdfUrl);
                },
                child: const Text("Read the book"),
              ),
            )
          : SfPdfViewer.asset("assets/pdf/the_happiness_project.pdf"),
    );
  }
}
