import 'package:flutter/material.dart';
import 'package:shrutiranga/pages/notepage.dart';
import 'package:shrutiranga/pages/startpage.dart';
import 'package:shrutiranga/pages/profilepage.dart';
import 'package:shrutiranga/pages/notepage.dart';
import 'package:shrutiranga/pages/signinpage.dart';
import 'package:shrutiranga/pages/thehappinessproject.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://tzpbvujxwakhuixialcd.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR6cGJ2dWp4d2FraHVpeGlhbGNkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTczMjQxNDYsImV4cCI6MjA3MjkwMDE0Nn0.lGy0Ze2tn9eIJKBgshgnUqx9lt_kEECvJw2UwGbSFXY",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Startpage());
  }
}
