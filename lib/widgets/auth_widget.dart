import 'package:flutter/material.dart';

class AuthWidget extends StatelessWidget {
  final String name;
  final IconData iconData;
  final TextEditingController controllerr;
  final String? Function(String?) validator;
  const AuthWidget({
    super.key,
    required this.name,
    required this.iconData,
    required this.controllerr,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        validator: validator,
        controller: controllerr,
        decoration: InputDecoration(
          label: Text(name),
          prefixIcon: Icon(iconData,color: Colors.teal,),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color.fromARGB(255, 248, 255, 254),
         
            )
          ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.teal
          )
        )  
        ),
        
      ),
    );
  }
}
