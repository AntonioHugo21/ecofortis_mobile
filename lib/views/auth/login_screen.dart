import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import 'register_screen.dart';
import '../dashboard/dashboard_screen.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();

}

class _LoginScreenState
    extends State<LoginScreen>{

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  @override
  Widget build(BuildContext context){

    return Scaffold(

      body: Padding(

        padding:
        const EdgeInsets.all(
            20),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children:[

            TextField(

              controller:
              emailController,

              decoration:
              const InputDecoration(

                labelText:
                "Email",

              ),

            ),

            const SizedBox(
              height:20,
            ),

            TextField(

              controller:
              passwordController,

              obscureText:true,

              decoration:
              const InputDecoration(

                labelText:
                "Senha",

              ),

            ),

            const SizedBox(
              height:20,
            ),

            ElevatedButton(

              onPressed:() async {

                await authService.login(

                  email:
                  emailController.text,

                  password:
                  passwordController.text,

                );

                Navigator.pushReplacement(

                  context,

                  MaterialPageRoute(

                    builder:(_)=>
                    DashboardScreen(),

                  ),

                );

              },

              child:
              const Text(
                "Entrar",
              ),

            ),

            TextButton(

              onPressed:(){

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(_)=>
                    const RegisterScreen(),

                  ),

                );

              },

              child:
              const Text(
                "Criar conta",
              ),

            )

          ],

        ),

      ),

    );

  }

}