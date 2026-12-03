import 'package:material_ui/material_ui.dart';
import 'package:store/theme.dart';

class TextFieldComponent extends StatelessWidget {
  const TextFieldComponent({super.key, this.hint, this.pickicon});

  final String? hint;
  final Icon? pickicon;

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(color: ImadStoreTheme.onSurface),
      decoration: InputDecoration(
        suffixIcon: Icon(Icons.info),
        hintText: 'Enter Your First Name . . .',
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
