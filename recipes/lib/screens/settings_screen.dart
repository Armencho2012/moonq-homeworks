import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        child: SizedBox(
          width: double.infinity,
          height: 44,
          child: SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
              ButtonSegment(value: ThemeMode.system, label: Text('System')),
              ButtonSegment(value: ThemeMode.light, label: Text('Light')),
            ],
            selected: {context.watch<ThemeProvider>().themeMode},
            onSelectionChanged: (value) {
              context.read<ThemeProvider>().setThemeMode(value.first);
            },
            showSelectedIcon: false,
            style: SegmentedButton.styleFrom(
              backgroundColor: const Color(0xFF172333),
              foregroundColor: Colors.white,
              selectedBackgroundColor: const Color(0xFF2979DB),
              selectedForegroundColor: Colors.white,
              side: const BorderSide(color: Color(0xFF4A5568)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
