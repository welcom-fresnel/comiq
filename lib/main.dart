import 'package:flutter/material.dart';
import 'package:comiq/page/login.dart';
import 'package:comiq/page/sing_up.dart';
//import 'package:comiq/monappli/publier_musique.dart';
import 'package:comiq/page/home_login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => Home_Loging(),
        '/login': (context)=> LoginPage(),
        '/singup': (context)=> SingupPage(),
        //'/publier': (context)=> Publier_Musique(), 
      },
    );
  }
}


