// ignore_for_file: avoid_unnecessary_containers

import 'package:material_ui/material_ui.dart';
import 'package:store/assets/Auth/login.dart';
import 'package:store/assets/Auth/signup.dart';
import 'package:store/theme.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  bool isSignIn = true;
  String switchText = "Sign In";

  void onclickchangecolor(bool issignin) {
    isSignIn = issignin;
    switchText = isSignIn ? " Sign In " : "Sign Up";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0C1511),
      body: SingleChildScrollView(
        child: Padding(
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
                    Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: ImadStoreTheme.outline),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  onclickchangecolor(true);
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 14),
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
                                padding: EdgeInsets.symmetric(vertical: 14),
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
                    ),

                    (isSignIn) ? Login() : SignUp(),

                    SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ImadStoreTheme.onPrimary,
                        padding: EdgeInsets.symmetric(
                          horizontal: 140,
                          vertical: 15,
                        ),
                        elevation: 0,
                        splashFactory: NoSplash.splashFactory,
                      ),
                      child: Text(switchText, style: ImadStoreTheme.labelLarge),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 80),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 44, 53, 49),
                  padding: EdgeInsets.symmetric(horizontal: 120, vertical: 15),
                  elevation: 0,
                  splashFactory: NoSplash.splashFactory,
                ),
                child: Text(
                  'Continue as Guest',
                  style: ImadStoreTheme.labelLarge,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Browse And Order as Guest",
                style: ImadStoreTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
