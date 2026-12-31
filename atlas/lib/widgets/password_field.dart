import 'package:material_ui/material_ui.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key, this.controller});

  final TextEditingController? controller;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscureText,
      style: const TextStyle(color: Color(0xFFF7FAFC)),
      textInputAction: TextInputAction.done,
      autofillHints: const [AutofillHints.password],
      decoration: InputDecoration(
        labelText: 'Գաղտնաբառ',
        labelStyle: const TextStyle(color: Color(0xFFB8C8D2)),
        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF91B8C8)),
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
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscureText = !_obscureText),
          icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
          tooltip: _obscureText ? 'Ցուցադրել գաղտնաբառը' : 'Թաքցնել գաղտնաբառը',
        ),
      ),
    );
  }
}
