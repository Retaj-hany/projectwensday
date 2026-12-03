import 'package:flutter/material.dart';
import 'package:projectwensday/providers/auth_provider.dart';
import 'package:projectwensday/screens/login_screen.dart';
import 'package:projectwensday/widgets/custom_textfeilds.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final objectprovider = context.read<AuthProvider>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                SizedBox(height: 30),
                Icon(
                  Icons.person_add_alt_1_outlined,
                  color: Colors.indigo,
                  size: 50,
                ),
                SizedBox(height: 10),
                Text(
                  "SignUp",
                  style: TextStyle(fontWeight: .bold, fontSize: 30),
                ),

                SizedBox(height: 20),
                CustomTextfeilds(
                  controller: name,
                  prefixIcon: Icons.person_2_outlined,
                  text: "Username",
                ),
                SizedBox(height: 4),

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
                SizedBox(height: 4),

                CustomTextfeilds(
                  controller: phone,
                  prefixIcon: Icons.phone_outlined,
                  text: "Phone",
                ),
                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      bool success = await objectprovider.SignUp(
                        name: name.text,
                        email: email.text,
                        password: password.text,
                        phone: phone.text,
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
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      }
                    }
                  },
                  child: Text("SignUp"),
                ),
                Row(
                  crossAxisAlignment: .center,
                  mainAxisAlignment: .center,
                  children: [
                    Text("Already have an account?"),
                    SizedBox(width: 4),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Login",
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
