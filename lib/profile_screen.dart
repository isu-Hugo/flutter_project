import 'package:flutter/material.dart';
import 'package:flutter_navbar/navbar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int indiceDaPagina = 0;
  List<Widget> telas = [
    Container(color: Colors.red),
    Container(color: Colors.amber),
    Container(color: Colors.lightGreen),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Navbar(),
      appBar: AppBar(
        title: Center(child: Text("Perfil")),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: telas[indiceDaPagina],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indiceDaPagina,
        onTap: (value) {
          setState(() {
            indiceDaPagina = value;
          });    
        },

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), 
            label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_pizza),
            label: "Pizza"),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Perfil"),
        ]),
    );
  }
}