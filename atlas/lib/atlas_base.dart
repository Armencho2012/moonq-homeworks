import 'package:atlas/screens/atlas_auth.dart';
import 'package:material_ui/material_ui.dart';

class AtlasBase extends StatelessWidget {
  const AtlasBase({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ATLAS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B87),
          brightness: Brightness.light,
        ),
      ),
      home: AtlasAuth(),
    );
  }
}