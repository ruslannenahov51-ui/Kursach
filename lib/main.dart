import 'package:kursach/page/start.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MedTracer',
      debugShowCheckedModeBanner: false,
      home: StartPage(),
    );
  }
}
