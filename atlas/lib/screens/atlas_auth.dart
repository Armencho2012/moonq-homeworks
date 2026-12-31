import 'package:atlas/widgets/auth_switch_bar.dart';
import 'package:atlas/widgets/auth_page.dart';
import 'package:material_ui/material_ui.dart';

class AtlasAuth extends StatefulWidget {
  const AtlasAuth({super.key});

  @override
  State<AtlasAuth> createState() => _AtlasAuthState();
}

class _AtlasAuthState extends State<AtlasAuth> {
  AuthOption _selected = AuthOption.logIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthPage(
        selected: _selected,
        onChanged: _selectAuthOption,
      ),
    );
  }

  void _selectAuthOption(AuthOption option) {
    setState(() => _selected = option);
  }
}
