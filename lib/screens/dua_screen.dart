import 'package:islamic_app/models/dua_model.dart';
import 'package:islamic_app/screens/dua_detail_screen.dart';

import 'package:material_ui/material_ui.dart';

class DuaScreen extends StatelessWidget {
  const DuaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daily Duas")),

      body: ListView.builder(
        itemCount: duas.length,
        itemBuilder: (context, index) {
          final dua = duas[index];
          return ListTile(
            title: Text(dua.title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DuaDetailsScreen(dua: dua)),
              );
            },
          );
        },
      ),
    );
  }
}
