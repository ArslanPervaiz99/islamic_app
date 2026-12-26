import 'package:islamic_app/screens/dua_screen.dart';
import 'package:islamic_app/screens/names_screen.dart';
import 'package:islamic_app/screens/tasbih_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'coming_soon_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // One entry for each button on the home screen.
    final features = [
      ('Tasbih Counter', Icons.touch_app),
      ('Daily Duas', Icons.menu_book),
      ('99 Names of ALLAH', Icons.star),
      ('99 Names of Prophet MUHAMMAD SAW', Icons.star),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Assalamu Alaikum'),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: features.length,
        itemBuilder: (context, index) {
          final (title, icon) = features[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(icon, size: 32, color: colors.primary),
              title: Text(title),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => switch (title) {
                      'Tasbih Counter' => const TasbihScreen(),
                      'Daily Duas' => const DuaScreen(),
                      '99 Names of ALLAH' => const NamesScreen(showName: false),
                      '99 Names of Prophet MUHAMMAD SAW' => const NamesScreen(
                        showName: true,
                      ),
                      _ => ComingSoonScreen(title: title),
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
