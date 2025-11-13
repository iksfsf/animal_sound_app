// ...existing code...
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart' as ap;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animal Sounds App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Animal Sounds'),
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
  
  final ap.AudioPlayer _player = ap.AudioPlayer();
  int _counter = 0;

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _playDogSound() async {
    // Replace the asset path with your actual asset filename if different.
    await _player.play(ap.AssetSource('33641__dobroide__20070408dogbark.wav'));
  }




  Future<void> _playCatSound() async {
    // Replace the asset path with your actual asset filename if different.
    await _player.play(ap.AssetSource('8__xserra__voice-cat-morph.wav'));
  }

  Future<void> _playGiraffeSound() async {
    // Replace the asset path with your actual asset filename if different.
    await _player.play(ap.AssetSource('715872__mastersoundboy2005__baby-alien-giraffe-sounds.mp3'));
  }




  Future<void> _playElephantSound() async {
    // Replace the asset path with your actual asset filename if different.
    await _player.play(ap.AssetSource('148873__vataaa__voice-elephant.mp3'));
  }



  Future<void> _playTigerSound() async {
    // Replace the asset path with your actual asset filename if different.
    await _player.play(ap.AssetSource('546834__szegvari__monster-tiger-wild-cold.wav'));
  }




  Future<void> _playLionSound() async {
    // Replace the asset path with your actual asset filename if different.
    await _player.play(ap.AssetSource('34664__erh__grod-beast-1.wav'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                'Press the buttons to hear animal sounds:',
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      setState(() => _counter++);
                      await _playDogSound();
                    },
                    icon: const Icon(Icons.pets),
                    label: const Text('Dog'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      setState(() => _counter++);
                      await _playCatSound();
                    },
                    icon: const Icon(Icons.pets),
                    label: const Text('Cat'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      setState(() => _counter++);
                      await _playLionSound();
                    },
                    icon: const Icon(Icons.pets),
                    label: const Text('Lion'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      setState(() => _counter++);
                      await _playGiraffeSound();
                    },
                    icon: const Icon(Icons.pets),
                    label: const Text('Giraffe'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      setState(() => _counter++);
                      await _playTigerSound();
                    },
                    icon: const Icon(Icons.pets),
                    label: const Text('Tiger'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      setState(() => _counter++);
                      await _playElephantSound();
                    },
                    icon: const Icon(Icons.pets),
                    label: const Text('Elephant'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
