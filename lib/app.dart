//import 'package:flutter/widgets.dart';
import 'package:flutter_widgets/pages/number_generater_game_pages.dart';
//import 'package:flutter_widgets/pages/richtext_pages.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGeneraterGamePages(),
    );
  }
}