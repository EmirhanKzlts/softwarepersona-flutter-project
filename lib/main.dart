import 'package:flutter_project/views/login_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bookies App',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.black)),
      home: LoginScreen(),
    );
  }
}
