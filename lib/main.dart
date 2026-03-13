import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const CounterApp());
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter With State',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CounterHomePage(),
    );
  }
}

class CounterHomePage extends StatefulWidget {
  const CounterHomePage({super.key});

  @override
  State<CounterHomePage> createState() => _CounterHomePageState();
}

class _CounterHomePageState extends State<CounterHomePage> {
  static const _counterKey = 'counter';

  int _counter = 0;
  bool _prefsReady = false;
  late final SharedPreferences _prefs;

  @override
  void initState() {
    super.initState();
    _loadCounter();
  }

  Future<void> _loadCounter() async {
    _prefs = await SharedPreferences.getInstance();
    final saved = _prefs.getInt(_counterKey) ?? 0;
    if (!mounted) return;
    setState(() {
      _counter = saved;
      _prefsReady = true;
    });
  }

  Future<void> _incrementCounter() async {
    final next = _counter + 1;
    setState(() {
      _counter = next;
    });
    await _prefs.setInt(_counterKey, next);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Счётчик нажатий'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Количество нажатий:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _prefsReady ? _incrementCounter : null,
              child: const Text('Нажать'),
            ),
          ],
        ),
      ),
    );
  }
}
