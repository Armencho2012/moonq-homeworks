import 'package:material_ui/material_ui.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key, this.controller});

  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      style: const TextStyle(color: Color(0xFFF7FAFC)),
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      decoration: InputDecoration(
        labelText: 'Էլ․ հասցե',
        labelStyle: const TextStyle(color: Color(0xFFB8C8D2)),
        prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF91B8C8)),
        filled: true,
        fillColor: const Color(0x22FFFFFF),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0x55FFFFFF)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0x55FFFFFF)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF68C7D8), width: 1.5),
        ),
      ),
    );
  }
}
