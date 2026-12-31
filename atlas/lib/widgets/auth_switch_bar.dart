import 'package:material_ui/material_ui.dart';

enum AuthOption { logIn, signUp }

class AuthSwitchBar extends StatelessWidget {
  const AuthSwitchBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });
  final AuthOption selected;
  final ValueChanged<AuthOption> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<AuthOption>(
          showSelectedIcon: false,
          style: SegmentedButton.styleFrom(
            backgroundColor: const Color(0x33253642),
            foregroundColor: const Color(0xFFE6EFF4),
            selectedBackgroundColor: const Color(0xFF1684A3),
            selectedForegroundColor: const Color(0xFFFFFFFF),
            side: const BorderSide(color: Color(0x55FFFFFF)),
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          ),
          segments: const [
            ButtonSegment<AuthOption>(
              value: AuthOption.logIn,
              label: Text('Մուտք'),
            ),
            ButtonSegment<AuthOption>(
              value: AuthOption.signUp,
              label: Text('Գրանցվել'),
            ),
          ],
          selected: {selected},
          onSelectionChanged: (selection) {
            onChanged(selection.first);
          },
        ),
      ),
    );
  }
}
