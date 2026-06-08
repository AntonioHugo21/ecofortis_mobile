import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../auth/login_screen.dart';
import '../dashboard/dashboard_screen.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();

}

class _SplashScreenState
    extends State<SplashScreen>{

  @override
  void initState(){

    super.initState();

    Timer(

      const Duration(seconds:3),

          (){

        User? user =
            FirebaseAuth.instance.currentUser;

        if(user != null){

          Navigator.pushReplacement(

            context,

            MaterialPageRoute(

              builder:(_)=>
                  DashboardScreen(),

            ),

          );

        }else{

          Navigator.pushReplacement(

            context,

            MaterialPageRoute(

              builder:(_)=>
              const LoginScreen(),

            ),

          );

        }

      },

    );

  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      backgroundColor:
      const Color(0xFFDFF5E1),

      body: const Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children:[

            Icon(

              Icons.eco,

              size:100,

              color:
              Color(0xFFA7D97B),

            ),

            SizedBox(height:20),

            Text(

              "EcoFortis",

              style: TextStyle(

                fontSize:30,

                fontWeight:
                FontWeight.bold,

              ),

            ),

            SizedBox(height:15),

            CircularProgressIndicator(),

          ],

        ),

      ),

    );

  }

}