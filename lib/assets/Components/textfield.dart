import 'package:material_ui/material_ui.dart';
import 'package:store/theme.dart';

class TextFieldComponent extends StatelessWidget {
  const TextFieldComponent({
    super.key,
    this.hint,
    this.pickicon,
    this.controller,
  });

  final String? hint;
  final Icon? pickicon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(color: ImadStoreTheme.onSurface),
      decoration: InputDecoration(
        suffixIcon: pickicon,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: ImadStoreTheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: ImadStoreTheme.outline),
        ),
      ),
      cursorColor: ImadStoreTheme.onSurface,
    );
  }
}
