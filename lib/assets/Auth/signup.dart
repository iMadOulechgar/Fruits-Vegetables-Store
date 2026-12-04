import 'package:material_ui/material_ui.dart';
import 'package:store/theme.dart';
import 'package:store/assets/Components/textfield.dart';

class SignUp extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmpassword = TextEditingController();
  final phonenumber = TextEditingController();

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
          controller: firstname,
        ),
        SizedBox(height: 15),
        Align(
          alignment: Alignment.topLeft,
          child: Text("Last Name", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextFieldComponent(
          hint: "Enter Your Last Name . . .",
          pickicon: Icon(Icons.badge_outlined),
          controller: lastname,
        ),
        SizedBox(height: 15),

        Align(
          alignment: Alignment.topLeft,
          child: Text("Email Address", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextFieldComponent(
          hint: "Enter Your Email Address . . .",
          pickicon: Icon(Icons.email),
          controller: email,
        ),
        SizedBox(height: 15),

        Align(
          alignment: Alignment.topLeft,
          child: Text("Password", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextField(
          controller: password,
          style: TextStyle(color: ImadStoreTheme.onSurface),
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.password),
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
          obscureText: true,
        ),
        SizedBox(height: 15),

        Align(
          alignment: Alignment.topLeft,
          child: Text("Confirm Password", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextField(
          controller: confirmpassword,
          style: TextStyle(color: ImadStoreTheme.onSurface),
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.password_rounded),
            hintText: 'Confirm Your Password . . .',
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
          obscureText: true,
        ),
        SizedBox(height: 15),
        Align(
          alignment: Alignment.topLeft,
          child: Text("Phone Number", style: ImadStoreTheme.bodyMedium),
        ),
        SizedBox(height: 10),
        TextField(
          controller: phonenumber,
          keyboardType: TextInputType.phone,
          style: TextStyle(color: ImadStoreTheme.onSurface),
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.phone),
            hintText: 'Enter Your Phone Number . . .',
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
