import 'package:islamic_app/models/allah_names.dart';
import 'package:islamic_app/models/prophet_names.dart';
import 'package:material_ui/material_ui.dart';

class NamesScreen extends StatelessWidget {
  // false = Name of ALLAH, True = Name of Prophet
  final bool showName;
  const NamesScreen({super.key, required this.showName});

  @override
  Widget build(BuildContext context) {
    final list = showName ? prophetNames : names;
    final title = showName
        ? '99 Names of Prophet MUHAMMD SAW'
        : '99 Names of ALLAH';
    return Scaffold(
      appBar: AppBar(
        // Scale down shrinks a long title so it is never cut off.
        title: FittedBox(fit: BoxFit.scaleDown, child: Text(title)),
      ),
      // Directionality makes the grid fill from right to left
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: GridView.builder(
          padding: EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 160,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final (arabic, name, meaning) = list[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("${index + 1}"),
                    FittedBox(
                      child: Text(
                        arabic,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(fontSize: 26),
                      ),
                    ),
                    Text(
                      name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(meaning, textAlign: TextAlign.center, maxLines: 2),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
