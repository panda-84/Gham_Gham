import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Login extends StatefulWidget {
  const new({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Form(child:SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/u (2).png', width: 270, height: 250),
              SizedBox(height: 10),
              
            ],
          ),
        )
        ),
      ),
    );
  }
}