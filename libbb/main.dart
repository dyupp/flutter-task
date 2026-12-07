import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String gitUrl = 'https://github.com/EyubovAR/flutter-layout-task';
const String smolguUrl = 'https://www.smolgu.ru';

const String initialText = 'Привет, Flutter!';
const String catText = 'Это котик';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Компоновка',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isCat = false;

  Future<void> _open(String url) async {
    final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Не удалось открыть $url')),
      );
    }
  }

  void _toggle() => setState(() => _isCat = !_isCat);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Компоновка')),
      body: SafeArea(
        child: Stack(
          children: [
            // Верхний ряд: лейбл слева, кнопка по центру, кнопка справа
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft, // прижат к левому краю
                      child: Text(
                        _isCat ? catText : initialText,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center( // по центру
                      child: ElevatedButton(
                        onPressed: () => _open(gitUrl),
                        child: const Text('Git проекта'),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight, // прижата к правому краю
                      child: ElevatedButton(
                        onPressed: () => _open(smolguUrl),
                        child: const Text('СмолГУ'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Картинка: по центру по горизонтали, прижата к низу с отступом 42 px
            Positioned(
              left: 0,
              right: 0,
              bottom: 42,
              child: Center(
                child: GestureDetector(
                  onTap: _toggle,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://cataas.com/cat?width=240&height=240',
                      width: 240,
                      height: 240,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 240,
                        height: 240,
                        color: Colors.grey.shade300,
                        alignment: Alignment.center,
                        child: const Icon(Icons.pets, size: 96),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
