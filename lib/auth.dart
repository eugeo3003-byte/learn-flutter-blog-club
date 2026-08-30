import 'package:flutter/material.dart';
import 'package:learn_flutter_blog_club/gen/assets.gen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

enum Tabs { login, singUp }

class _AuthScreenState extends State<AuthScreen> {
  Tabs selectedTab = Tabs.login;

  void _onChangeTab(Tabs tab) {
    setState(() {
      selectedTab = tab;
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeData themeData = Theme.of(context);
    ColorScheme colorScheme = themeData.colorScheme;
    var textStyle = TextStyle(
      color: colorScheme.onPrimary,
      fontSize: 18,
      fontWeight: FontWeight.bold,
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Assets.img.icons.logo.svg(),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextButton(
                            onPressed: () {
                              _onChangeTab(Tabs.login);
                            },
                            child: Text(
                              "LOGIN",
                              style: textStyle.apply(
                                color: selectedTab == Tabs.login
                                    ? Colors.white
                                    : Colors.white54,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              _onChangeTab(Tabs.singUp);
                            },
                            child: Text("SIGN UP", style: textStyle),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(32),
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(32, 48, 32, 32),
                            child: selectedTab == Tabs.login
                                ? _Login(themeData: themeData)
                                : _SingUp(themeData: themeData),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Login extends StatelessWidget {
  const new({super.key, required this.themeData});

  final ThemeData themeData;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Welcome back", style: themeData.textTheme.headlineMedium),
        SizedBox(height: 8),
        Text(
          "Sign in with your account",
          style: themeData.textTheme.titleMedium!.apply(fontSizeFactor: 0.8),
        ),
        SizedBox(height: 16),

        TextField(
          decoration: InputDecoration(
            label: Text("Username"),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary.withAlpha(50),
                width: 2,
              ),
            ),
          ),
        ),
        PasswordTextField(),
        SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {},
          style: ButtonStyle(
            minimumSize: WidgetStatePropertyAll(
              Size(MediaQuery.of(context).size.width, 60),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          child: Text("LOGIN"),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Forgot your password?"),
            SizedBox(width: 8),
            TextButton(onPressed: () {}, child: Text("Reset here")),
          ],
        ),
        SizedBox(height: 16),
        Center(
          child: Text("OR SIGN IN WITH", style: TextStyle(letterSpacing: 2)),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.img.icons.google.image(height: 36, width: 36),
            SizedBox(width: 24),
            Assets.img.icons.facebook.image(height: 36, width: 36),
            SizedBox(width: 24),
            Assets.img.icons.twitter.image(height: 36, width: 36),
          ],
        ),
      ],
    );
  }
}

class _SingUp extends StatelessWidget {
  const new({super.key, required this.themeData});

  final ThemeData themeData;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Welcome to Blog Club", style: themeData.textTheme.headlineMedium),
        SizedBox(height: 8),
        Text(
          "Please enter your information",
          style: themeData.textTheme.titleMedium!.apply(fontSizeFactor: 0.8),
        ),
        SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            label: Text("Full Name"),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary.withAlpha(50),
                width: 2,
              ),
            ),
          ),
        ),

        TextField(
          decoration: InputDecoration(
            label: Text("Username"),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary.withAlpha(50),
                width: 2,
              ),
            ),
          ),
        ),
        PasswordTextField(),
        SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {},
          style: ButtonStyle(
            minimumSize: WidgetStatePropertyAll(
              Size(MediaQuery.of(context).size.width, 60),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          child: Text("SIGN UP"),
        ),

        SizedBox(height: 16),
        Center(
          child: Text("OR SIGN UP WITH", style: TextStyle(letterSpacing: 2)),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.img.icons.google.image(height: 36, width: 36),
            SizedBox(width: 24),
            Assets.img.icons.facebook.image(height: 36, width: 36),
            SizedBox(width: 24),
            Assets.img.icons.twitter.image(height: 36, width: 36),
          ],
        ),
      ],
    );
  }
}

class PasswordTextField extends StatefulWidget {
  const new({super.key});

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool isObscure = false;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isObscure,
      enableSuggestions: false,
      autocorrect: false,
      decoration: InputDecoration(
        label: Text("Password"),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary.withAlpha(50),
            width: 2,
          ),
        ),
        suffix: TextButton(
          onPressed: () {
            setState(() {
              isObscure = !isObscure;
            });
          },
          style: ButtonStyle(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
          child: Text(
            isObscure ? "Show" : "Hide",
            style: TextStyle(fontSize: 14),
          ),
        ),
      ),
    );
  }
}
