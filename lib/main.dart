import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAvJi1wCKJFO--3MAEbFaslJcAJPcuCpeM",
      authDomain: "ia-para-usuarios-de-vehiculos.firebaseapp.com",
      projectId: "ia-para-usuarios-de-vehiculos",
      storageBucket: "ia-para-usuarios-de-vehiculos.firebasestorage.app",
      messagingSenderId: "293992251570",
      appId: "1:293992251570:android:7e31a99c5a769b1b82c9ab",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MOBI - IA para Vehículos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'MOBI - Inicio'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.directions_car,
              size: 100,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),
            const Text(
              '¡Firebase conectado exitosamente!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'MOBI - Asistente IA para Vehículos',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}