import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(),
      home:  Scaffold(
        appBar : AppBar(
          backgroundColor: Colors.pink,
          title: Center(child: const Text("Flutter title")),
      ),
        body: const Center(child: const Text("Hello Flutter")),
      ),
    );
  }
}


