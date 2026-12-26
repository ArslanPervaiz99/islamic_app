import 'package:material_ui/material_ui.dart';

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  int count = 0;

  //static const int target = 33;
  void increase() {
    setState(() {
      count++;
    });
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tasbih Counter")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$count', style: const TextStyle(fontSize: 80)),
            //Text("Round of $target Completed: ${count ~/ target}"),
            const SizedBox(height: 32),
            SizedBox(
              width: 200,
              height: 200,
              child: FilledButton(
                onPressed: increase,
                style: FilledButton.styleFrom(shape: const CircleBorder()),
                child: const Text("Tap", style: TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(height: 24),
            TextButton(onPressed: reset, child: const Text("Reset")),
          ],
        ),
      ),
    );
  }
}
