import 'package:flutter/material.dart';
import 'package:flutter_application_13/providers/auth_provider.dart';
import 'package:flutter_application_13/screens/Home.dart';
import 'package:flutter_application_13/screens/sign_Page.dart';
import 'package:flutter_application_13/widgets/auth_widget.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    final TextEditingController email = TextEditingController();
    final TextEditingController password = TextEditingController();
    final globalKey = GlobalKey<FormState>();
    return Scaffold(

      body: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 244, 255, 254)
        ),
        child: Center(
          child: Form(
            key: globalKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock, color: Colors.teal,size: 80,),
              
                 Text(
                    "Welcome Back !! ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                
                Text(
                  "Login to continue ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10,color: const Color.fromARGB(255, 33, 40, 44)),
                ),
                SizedBox(height: 10,),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30)
                  ),
                  child: AuthWidget(
                    name: "Email",
                    iconData: Icons.email,
                    controllerr: email,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter ur email ";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 20),
                Container(
                   decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30)
                   ),
                  child: AuthWidget(
                    name: "Password",
                    iconData: Icons.password,
                    controllerr: password,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter ur password ";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 150 ,
                  height: 50,
                  decoration: BoxDecoration(
                    
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                    onPressed: () async {
                      if (globalKey.currentState!.validate()) {
                        await provider.Login(
                          email: email.text,
                          password: password.text,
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
                          SnackBar(content: Text(provider.acc?.massege ?? " ")),
                        );
                      }
                    },
                    child: Text("Login",style: TextStyle(color: Colors.white),),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("U Dont have an account? "),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignPage()),
                        );
                      },
                      child: Text("SignUp",style: TextStyle(color: const Color.fromARGB(255, 62, 111, 218))),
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
