import 'package:islamic_app/models/dua_model.dart';
import 'package:material_ui/material_ui.dart';

class DuaDetailsScreen extends StatelessWidget {
  const DuaDetailsScreen({super.key, required this.dua});
  final DuaModel dua;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(dua.title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            dua.arabic,
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: const TextStyle(fontSize: 32, height: 2),
          ),
          const SizedBox(height: 24),
          Text(dua.meaning, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 16),
          Text("Source: ${dua.source}"),
        ],
      ),
    );
  }
}
