import 'package:material_ui/material_ui.dart';
import 'package:store/assets/Components/textfield.dart';
import 'package:store/theme.dart';

class Login extends StatefulWidget {
  const new({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final password = TextEditingController();

    return Column(
      children: [
        SizedBox(height: 25),
        Align(
          alignment: Alignment.topLeft,
          child: Text('Email Address', style: ImadStoreTheme.bodyMedium),
        ),

        SizedBox(height: 10),

        TextFieldComponent(
          hint: 'Enter Your Email . . . .',
          pickicon: Icon(Icons.email),
          controller: email,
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

        TextFieldComponent(
          hint: 'Enter Your Password . . . .',
          pickicon: Icon(Icons.password),
          controller: password,
        ),
      ],
    );
  }
}
