import 'package:flutter/material.dart';
import 'package:notes_application/providers/my_auth_provider.dart';
import 'package:notes_application/utils/route_helper.dart';
import 'package:provider/provider.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  TextEditingController email = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forget Password')),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 500),
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                TextFormField(
                  controller: email,
                  decoration: InputDecoration(
                    hintText: 'Enter the email id',
                    labelText: 'Email',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a valid mail';
                    }
                    return null;
                  },
                ),
                Consumer<MyAuthProvider>(
                  builder: (context, provider, child) {
                    return provider.loading
                        ? Center(child: CircularProgressIndicator())
                        : (provider.isSuccess
                              ? ElevatedButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      RouteHelper.login,
                                    );
                                    provider.isSuccess = false;
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.purple.shade400,
                                    elevation: 8,
                                  ),
                                  child: Text('<-  Login Screen'),
                                )
                              : ElevatedButton(
                                  onPressed: () {
                                    if (formkey.currentState!.validate()) {
                                      provider.forgotpassword(
                                        email.text.trim(),
                                      );
                                    }
                                  },
                                  child: Text('Submit'),
                                ));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
