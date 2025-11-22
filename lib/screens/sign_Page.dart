import 'package:flutter/material.dart';
import 'package:flutter_application_13/providers/auth_provider.dart';
import 'package:flutter_application_13/screens/Home.dart';
import 'package:flutter_application_13/screens/Login_Page.dart';
import 'package:flutter_application_13/widgets/auth_widget.dart';
import 'package:provider/provider.dart';

class SignPage extends StatelessWidget {
  const SignPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();

    final TextEditingController email = TextEditingController();
    final TextEditingController password = TextEditingController();
    final TextEditingController name = TextEditingController();
    final TextEditingController phone = TextEditingController();

    final globalKey = GlobalKey<FormState>();

    return Scaffold(
     
      body: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 244, 255, 254),
        ),
        child: Center(
          child: Form(
            key: globalKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_add, color: Colors.teal, size: 80),

                const Text(
                  "Create Account",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 30),
                ),

                const Text(
                  "Sign up to continue",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      color: Color.fromARGB(255, 33, 40, 44)),
                ),

                SizedBox(height: 20),

                // EMAIL
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30)),
                  child: AuthWidget(
                    name: "Email",
                    iconData: Icons.email,
                    controllerr: email,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your email";
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: 15),

                // USERNAME
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30)),
                  child: AuthWidget(
                    name: "User Name",
                    iconData: Icons.person,
                    controllerr: name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your name";
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: 15),

                // PASSWORD
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30)),
                  child: AuthWidget(
                    name: "Password",
                    iconData: Icons.password,
                    controllerr: password,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your password";
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: 15),

                // PHONE
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30)),
                  child: AuthWidget(
                    name: "Phone",
                    iconData: Icons.phone,
                    controllerr: phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your phone number";
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: 20),

                // BUTTON
                Container(
                  width: 150,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal),
                    onPressed: () async {
                      if (globalKey.currentState!.validate()) {
                        await provider.SignUp(
                          name: name.text,
                          email: email.text,
                          password: password.text,
                          phone: phone.text,
                        );

                        if (provider.acc?.status == true) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  HomePage(userid: provider.acc!.userid),
                            ),
                          );
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text(provider.acc?.massege ?? " ")),
                        );
                      }
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account? "),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => LoginPage()),
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                            color:
                                Color.fromARGB(255, 62, 111, 218)),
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
