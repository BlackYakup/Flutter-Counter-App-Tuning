import 'package:counter_app/custom_elevated_button.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomElevatedButton(
                  onPressed: _plusEins,
                  bgColor: Colors.white,
                  fgColor: Colors.blue,
                  label: "+1"
                ),
                CustomElevatedButton(
                  onPressed: _minusEins,
                  bgColor: Colors.white,
                  fgColor: Colors.red,
                  label: "-1"
                ),
                CustomElevatedButton(
                  onPressed: _plusZwei,
                  bgColor: Colors.white,
                  fgColor: Colors.green,
                  label: "+2"
                ),
                CustomElevatedButton(
                  onPressed: _minusZwei,
                  bgColor: Colors.white,
                  fgColor: Colors.orange,
                  label: "-2"
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomElevatedButton(
                  onPressed: _counterVerdoppeln,
                  bgColor: Colors.deepPurple,
                  fgColor: Colors.white,
                  label: "Verdoppeln"
                ),
                CustomElevatedButton(
                  onPressed: _counterHalbieren,
                  bgColor: Colors.deepPurple,
                  fgColor: Colors.white,
                  label: "Halbieren"
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _plusEins() {
    setState(() {
      _counter++;
    });
  }

  void _minusEins() {
    setState(() {
      _counter--;
    });
  }

  void _plusZwei() {
    setState(() {
      _counter += 2;
    });
  }

  void _minusZwei() {
    setState(() {
      _counter -= 2;
    });
  }

  void _counterVerdoppeln() {
    setState(() {
      _counter *= 2;
    });
  }

  void _counterHalbieren() {
    setState(() {
      _counter ~/= 2;
    });
  }
}
