import 'package:benin_market/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: const HomeScreen() ,
    theme: ThemeData.dark(useMaterial3: true),
  ));
}

