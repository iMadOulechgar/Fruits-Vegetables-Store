import 'package:material_ui/material_ui.dart';
import 'package:store/theme.dart';
import 'package:store/assets/Pages/textfield.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 25),
        Align(
          alignment: Alignment.topLeft,
          child: Text("First Name", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextFieldComponent(
          hint: "Enter Your First Name . . .",
          pickicon: Icon(Icons.person_outline),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Text("Last Name", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextFieldComponent(
          hint: "Enter Your Last Name . . .",
          pickicon: Icon(Icons.badge_outlined),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Text("Email Address", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextFieldComponent(
          hint: "Enter Your Email Address . . .",
          pickicon: Icon(Icons.email),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Text("Password", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextFieldComponent(
          hint: "Enter Your Password . . .",
          pickicon: Icon(Icons.visibility),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Text("Confirm Password", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextFieldComponent(
          hint: "Confirm Your Password . . .",
          pickicon: Icon(Icons.visibility),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Text("Phone Number", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
