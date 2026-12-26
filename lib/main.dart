import 'package:islamic_app/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const IslamicApp());
}

class IslamicApp extends StatelessWidget {
  const IslamicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Islamic App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff0f5e4d)),
      ),
      home: const HomeScreen(),
    );
  }
}
