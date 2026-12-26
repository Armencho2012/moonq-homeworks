import 'package:material_ui/material_ui.dart';

class CookingScreen extends StatefulWidget {
  final String recipeName;
  final List<String> instructions;

  const CookingScreen({
    super.key,
    required this.recipeName,
    required this.instructions,
  });

  @override
  State<CookingScreen> createState() => _CookingScreenState();
}

class _CookingScreenState extends State<CookingScreen> {
  final PageController _controller = PageController();
  int _currentStep = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToStep(int step) {
    _controller.animateToPage(
      step,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.instructions.length;
    final progress = total == 0 ? 0.0 : (_currentStep + 1) / total;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recipeName),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: colors.surfaceContainerHighest,
          ),
        ),
      ),
      body: total == 0
          ? const Center(child: Text('Պատրաստման քայլեր չկան'))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                  child: Text(
                    'Քայլ ${_currentStep + 1} / $total',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: total,
                    onPageChanged: (index) {
                      setState(() => _currentStep = index);
                    },
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                      child: Center(
                        child: Text(
                          widget.instructions[index],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 30,
                            height: 1.35,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _currentStep == 0
                                ? null
                                : () => _goToStep(_currentStep - 1),
                            child: const Text('Նախորդ'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: _currentStep == total - 1
                                ? () => Navigator.pop(context)
                                : () => _goToStep(_currentStep + 1),
                            child: Text(
                              _currentStep == total - 1
                                  ? 'Պատրաստ է 🎉'
                                  : 'Հաջորդ',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
