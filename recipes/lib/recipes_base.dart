import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/shopping_list_provider.dart';
import 'package:recipes/providers/theme_provider.dart';
import 'package:recipes/screens/recipes_main.dart';

class RecipesBase extends StatelessWidget {
  const RecipesBase({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeProvider>().themeMode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipes App',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeMode,
      // Keep the shopping list provider inside the app's Navigator subtree so
      // pages pushed by Navigator can always find it.
      builder: (context, child) => ChangeNotifierProvider.value(
        value: context.read<ShoppingListProvider>(),
        child: child ?? const SizedBox.shrink(),
      ),
      home: const RecipesMain(),
    );
  }
}
