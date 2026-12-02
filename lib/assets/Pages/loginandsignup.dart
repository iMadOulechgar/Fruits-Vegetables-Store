import 'package:material_ui/material_ui.dart';
import 'package:store/theme.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  bool isSignIn = true;
  void onclickchangecolor(bool issignin) => isSignIn = issignin;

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
            SizedBox(height: 45),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: ImadStoreTheme.outline, width: 1),
                borderRadius: BorderRadius.circular(25),
                color: ImadStoreTheme.surfaceHigh,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              onclickchangecolor(true);
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            backgroundColor: isSignIn
                                ? ImadStoreTheme.onPrimary
                                : ImadStoreTheme.surfaceHigh,
                            elevation: 0,
                            overlayColor: Colors.transparent,
                            shadowColor: Colors.transparent,

                            splashFactory: NoSplash.splashFactory,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Text(
                            'Sign in',
                            style: TextStyle(
                              color: ImadStoreTheme.onSurfaceMuted,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              onclickchangecolor(false);
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            backgroundColor: isSignIn
                                ? ImadStoreTheme.surfaceHigh
                                : ImadStoreTheme.onPrimary,
                            elevation: 0,
                            overlayColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            splashFactory: NoSplash.splashFactory,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              color: ImadStoreTheme.onSurfaceMuted,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 35),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      'Email Address',
                      style: ImadStoreTheme.bodyMedium,
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    decoration: InputDecoration(
                      suffixIcon: Icon(Icons.email),
                      hintText: 'Enter Your Email . . .',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text('Password', style: ImadStoreTheme.bodyMedium),
                      Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Forgot?',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  TextField(
                    decoration: InputDecoration(
                      suffixIcon: Icon(Icons.visibility),
                      hintText: 'Enter Your Password . . .',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
