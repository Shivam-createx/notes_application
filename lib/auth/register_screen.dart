import 'package:flutter/material.dart';
import 'package:notes_application/providers/my_auth_provider.dart';
import 'package:notes_application/utils/route_helper.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register Screen')),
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
                  controller: name,
                  decoration: InputDecoration(hintText: 'Enter Your Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter a Valid name';
                    }
                    return null;
                  },
                ),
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
                    return provider.loading ? Center(child: CircularProgressIndicator(),) : ElevatedButton(
                      onPressed: () {
                        if (formkey.currentState!.validate()) {
                          provider.register(
                            name.text,
                            email.text,
                            password.text,
                          );
                        }
                      },
                      child: Text('Register'),
                    );
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already Registered?'),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RouteHelper.login);
                      },
                      child: Text('Login Here'),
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
