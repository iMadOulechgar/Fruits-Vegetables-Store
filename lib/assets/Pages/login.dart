import 'package:material_ui/material_ui.dart';
import 'package:store/theme.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 25),
        Align(
          alignment: Alignment.topLeft,
          child: Text('Email Address', style: ImadStoreTheme.bodyMedium),
        ),

        SizedBox(height: 10),

        TextField(
          style: TextStyle(color: ImadStoreTheme.onSurface),
          decoration: InputDecoration(
            suffixIcon: Icon(Icons.email),
            hintText: 'Enter Your Email . . .',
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
        ),
        SizedBox(height: 6),
        Row(
          children: [
            Text('Password', style: ImadStoreTheme.bodyMedium),
            Spacer(),
            TextButton(
              onPressed: () {},
              child: Text(
                'Forgot?',
                style: TextStyle(fontSize: 14, color: Colors.blueAccent),
              ),
            ),
          ],
        ),

        TextField(
          style: TextStyle(color: ImadStoreTheme.onSurface),
          decoration: InputDecoration(
            suffixIcon: Icon(Icons.visibility),
            hintText: 'Enter Your Password . . .',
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
        ),
      ],
    );
  }
}
