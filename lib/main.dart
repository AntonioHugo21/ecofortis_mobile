import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

import 'views/splash/splash_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(

    options:
    DefaultFirebaseOptions.currentPlatform,

  );

  runApp(

    const MyApp(),

  );

}

class MyApp extends StatelessWidget {

  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context){

    return MaterialApp(

      debugShowCheckedModeBanner:
      false,

      title: "EcoFortis",

      theme: ThemeData(

        primarySwatch:
        Colors.green,

        scaffoldBackgroundColor:
        const Color(0xFFDFF5E1),

      ),

      home:
      const SplashScreen(),

    );

  }

}