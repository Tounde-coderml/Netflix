import 'package:benin_market/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
      theme: ThemeData.dark(useMaterial3: true),
    );
  }
}

void main() {
  runApp(const MyApp());
}
