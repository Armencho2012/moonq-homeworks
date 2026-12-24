import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/shopping_list_provider.dart';

class AddButton extends StatefulWidget {
  final String ingredient;

  const AddButton({super.key, required this.ingredient});

  @override
  State<AddButton> createState() => _AddButtonState();
}

class _AddButtonState extends State<AddButton> {
  double _scale = 1.0;

  Future<void> _onPressed(BuildContext context, bool wasAdded) async {
    setState(() => _scale = 1.3);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) {
        setState(() => _scale = 1.0);
      }
    });

    final provider = context.read<ShoppingListProvider>();
    await provider.toggle(widget.ingredient);

    if (wasAdded && context.mounted) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Հանվեց գնումների ցուցակից'),
          action: SnackBarAction(
            label: 'Չեղարկել',
            onPressed: () => provider.toggle(widget.ingredient),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAdded = context.select<ShoppingListProvider, bool>(
      (provider) => provider.contains(widget.ingredient),
    );
    final colors = Theme.of(context).colorScheme;

    return IconButton(
      tooltip: isAdded
          ? 'Հեռացնել գնումների ցուցակից'
          : 'Ավելացնել գնումների ցուցակ',
      onPressed: () => _onPressed(context, isAdded),
      icon: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 150),
        child: Icon(
          isAdded ? Icons.check : Icons.add,
          color: isAdded ? colors.primary : colors.onSurface,
        ),
      ),
    );
  }
}

