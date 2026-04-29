import 'package:flutter/material.dart';
import 'package:flutter_navbar/navbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Navbar(),
      appBar: AppBar( 
        title: Center(child: Text("Home page"),),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        
        ),
    );
  }
}