import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../dashboard/dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {

  const RegisterScreen({
    super.key,
  });

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();

}

class _RegisterScreenState
    extends State<RegisterScreen>{

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Criar Conta",
        ),

      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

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

            TextField(

              controller:
              confirmPasswordController,

              obscureText:true,

              decoration:
              const InputDecoration(

                labelText:
                "Confirmar senha",

              ),

            ),

            const SizedBox(
              height:30,
            ),

            ElevatedButton(

              onPressed:() async {

                if(passwordController.text
                    !=
                    confirmPasswordController.text){

                  ScaffoldMessenger.of(
                      context
                  ).showSnackBar(

                    const SnackBar(

                      content: Text(
                        "As senhas não coincidem",
                      ),

                    ),

                  );

                  return;

                }

                try{

                  await authService.register(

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

                }

                catch(e){

                  ScaffoldMessenger.of(
                      context
                  ).showSnackBar(

                    SnackBar(

                      content:
                      Text(
                        e.toString(),
                      ),

                    ),

                  );

                }

              },

              child:
              const Text(
                "Cadastrar",
              ),

            ),

          ],

        ),

      ),

    );

  }

}