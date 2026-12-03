import 'package:flutter/material.dart';
import 'pages/homepage.dart';
import 'pages/getpage.dart';  
import 'pages/postpage.dart';
import 'pages/putpage.dart';
import 'pages/patchpage.dart';
import 'pages/deletepage.dart';
import 'pages/contactlist.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => HomePage(),
        '/getpage': (context) => GetPage(),
        '/postpage': (context) =>  PostPage(),
        '/putpage': (context) =>  PutPage(),
        '/patchpage': (context) =>  PatchPage(),
        '/deletepage': (context) => DeletePage(),
        '/contactlist': (context) => ContactListPage(),
      },
      initialRoute: '/',
    ); //MaterialApp
  }
}