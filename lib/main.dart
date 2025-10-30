import 'package:flutter/material.dart';
class ColorProvider with ChangeNotifier {
  Color _color = Colors.blue;

  Color get color => _color;

  void changeColor(Color newColor) {
    _color = newColor;
    notifyListeners();
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'color_provider.dart';
import 'home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ColorProvider(),
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ColorProvider>(
      builder: (context, colorProvider, child) {
        return MaterialApp(
          home: const HomePage(),
          theme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: colorProvider.color,
          ),
        );
      },
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'color_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorProvider = Provider.of<ColorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Color Changer")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Tap a color to change background"),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                _colorButton(context, Colors.red),
                _colorButton(context, Colors.green),
                _colorButton(context, Colors.purple),
                _colorButton(context, Colors.orange),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorButton(BuildContext context, Color color) {
    return GestureDetector(
      onTap: () => context.read<ColorProvider>().changeColor(color),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}