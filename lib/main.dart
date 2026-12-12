import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_car_installment_app/views/splashscreen_ui.dart';

void main() {
  runApp(
  const FlutterTaxiFareApp(),
  );
}
class FlutterTaxiFareApp extends StatefulWidget {
  const FlutterTaxiFareApp({super.key});

  @override
  State<FlutterTaxiFareApp> createState() => _FlutterTaxiFareAppState();
}

class _FlutterTaxiFareAppState extends State<FlutterTaxiFareApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
          ),
      ),
    );

  }
}
