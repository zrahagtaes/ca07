import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ---- MODEL ----
class MoodModel with ChangeNotifier {
  Mood _mood = Mood.happy;

  Mood get mood => _mood;

  void setHappy() {
    _mood = Mood.happy;
    notifyListeners();
  }

  void setSad() {
    _mood = Mood.sad;
    notifyListeners();
  }

  void setAngry() {
    _mood = Mood.angry;
    notifyListeners();
  }

  // Map mood -> asset path
  String get assetPath {
    switch (_mood) {
      case Mood.happy:
        return 'assets/images/happy.png';
      case Mood.sad:
        return 'assets/images/sad.png';
      case Mood.angry:
        return 'assets/images/angry.png';
    }
  }

  String get label {
    switch (_mood) {
      case Mood.happy:
        return 'Happy';
      case Mood.sad:
        return 'Sad';
      case Mood.angry:
        return 'Angry';
    }
  }
}

enum Mood { happy, sad, angry }

// ---- APP ----
void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => MoodModel(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Toggle Challenge',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood Toggle Challenge')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('How are you feeling?', style: TextStyle(fontSize: 24)),
            SizedBox(height: 30),
            MoodDisplay(),
            SizedBox(height: 40),
            MoodButtons(),
          ],
        ),
      ),
    );
  }
}

// ---- UI WIDGETS ----
class MoodDisplay extends StatelessWidget {
  const MoodDisplay({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, model, _) {
        return Column(
          children: [
            Image.asset(
              model.assetPath,
              width: 180,
              height: 180,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 12),
            Text(model.label, style: const TextStyle(fontSize: 20)),
          ],
        );
      },
    );
  }
}

class MoodButtons extends StatelessWidget {
  const MoodButtons({super.key});
  @override
  Widget build(BuildContext context) {
    final model = Provider.of<MoodModel>(context, listen: false);
    return Wrap(
      spacing: 12,
      children: [
        ElevatedButton(onPressed: model.setHappy, child: const Text('Happy')),
        ElevatedButton(onPressed: model.setSad, child: const Text('Sad')),
        ElevatedButton(onPressed: model.setAngry, child: const Text('Angry')),
      ],
    );
  }
}
