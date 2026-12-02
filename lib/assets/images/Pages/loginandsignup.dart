import 'package:material_ui/material_ui.dart';
import 'package:store/theme.dart';

void main() {
  runApp(const Auth());
}

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  bool isSignIn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0C1511),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            SizedBox(height: 15),
            Align(
              alignment: Alignment.topCenter,
              child: Image.asset(
                'lib/assets/Images/Logo.png',
                width: 160,
                height: 160,
              ),
            ),
            Text("Imad Store", style: ImadStoreTheme.headlineSmall),
            SizedBox(height: 8),
            Text(
              'Fresh Produce & Store Management',
              style: ImadStoreTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
