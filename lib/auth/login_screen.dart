import 'package:flutter/material.dart';
import 'package:notes_application/providers/my_auth_provider.dart';
import 'package:notes_application/utils/route_helper.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Screen')),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 500),
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                Image.asset('assets/logo/logo.webp', height: 60),
                TextFormField(
                  controller: email,
                  decoration: InputDecoration(hintText: 'Enter Email'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter a valid email';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: password,
                  decoration: InputDecoration(hintText: 'Enter Password'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter the correct password';
                    }
                    return null;
                  },
                ),
                Consumer<MyAuthProvider>(
                  builder: (context, provider, child) {
                    return provider.loading
                        ? Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () {
                              if (formkey.currentState!.validate()) {
                                provider.login(email.text, password.text);
                              }
                            },
                            child: Text('Login'),
                          );
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RouteHelper.forgotpass);
                      },
                      child: Text('Forgot Password!'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('New user?'),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RouteHelper.register);
                      },
                      child: Text('Register Here'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
