import 'package:flutter/material.dart';
import 'package:projectwensday/providers/auth_provider.dart';
import 'package:projectwensday/screens/home_screen.dart';
import 'package:projectwensday/screens/signup_screen.dart';
import 'package:projectwensday/widgets/custom_textfeilds.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final objectprovider = context.read<AuthProvider>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formkey,
            child: Column
            (
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                SizedBox(height: 30),
                Icon(Icons.login_outlined, color: Colors.indigo, size: 50),
                SizedBox(height: 10),
                Text(
                  "Login",
                  style: TextStyle(fontWeight: .bold, fontSize: 30),
                ),

                SizedBox(height: 20),

                CustomTextfeilds(
                  controller: email,
                  prefixIcon: Icons.email_outlined,
                  text: "Email",
                ),
                SizedBox(height: 4),

                CustomTextfeilds(
                  controller: password,
                  prefixIcon: Icons.lock_outline,
                  sufixIcon: Icons.visibility_off_sharp,
                  text: "Password",
                ),
                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      bool success = await objectprovider.Login(
                        email: email.text,
                        password: password.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(
                            child: Text(
                              "${objectprovider.model?.message ?? ""}",
                            ),
                          ),
                          backgroundColor: success ? Colors.green : Colors.red,
                        ),
                      );
                      if (success) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      }
                    }
                  },
                  child: Text("Login"),
                ),
                Row(
                  crossAxisAlignment: .center,
                  mainAxisAlignment: .center,
                  children: [
                    Text("Don't have an account?"),
                    SizedBox(width: 4),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "SignUp",
                        style: TextStyle(fontWeight: .bold, color: Colors.blue),
                      ),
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
