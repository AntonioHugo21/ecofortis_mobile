import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {

  ProfileScreen({super.key});

  final User? user =
      FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
          "Perfil",
        ),

      ),

      body: Padding(

        padding:
        const EdgeInsets.all(20),

        child: Column(

          children:[

            const CircleAvatar(

              radius:50,

              child: Icon(

                Icons.person,

                size:50,

              ),

            ),

            const SizedBox(
              height:20,
            ),

            Text(

              user?.email ??
              "Usuário",

              style:
              const TextStyle(

                fontSize:22,

                fontWeight:
                FontWeight.bold,

              ),

            ),

          ],

        ),

      ),

    );

  }

}