import 'package:flutter/material.dart';

import 'screens/form_screen.dart'; 
import 'screens/product_form_screen.dart'; 

void main () {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registration App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(), 
        '/user_registration': (context) => const FormScreen(),
        '/product_registration': (context) => const ProductFormScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Menu',
        style: TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Button to User Registration Form
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/user_registration');
                },
                child: const Text('User Registration Form'),
              ),
            ),
            
            // Button to Product Registration Form
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/product_registration');
                },
                child: const Text('Product Registration Form'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}