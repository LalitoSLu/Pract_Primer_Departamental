import 'package:flutter/material.dart';
import 'Primera.dart';
import 'Segunda.dart';
import 'Pract4.dart';
import 'JuegoRPS.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menú Principal"),
        backgroundColor: Colors.deepPurple, // 🎨 Cambié a morado
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.indigo], // 🎨 Nuevos colores
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Text(
                  "Menú de Prácticas",
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.looks_one),
              title: const Text("Práctica 1"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Primera()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.looks_two),
              title: const Text("Práctica 2"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Segunda()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.looks_4),
              title: const Text("Práctica 4 (Registro)"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Prac4()),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.videogame_asset),
              title: const Text("Juego: Piedra, Papel o Tijera"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const JuegoRPS()),
              ),
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.indigo], // 🎨 Nuevos colores
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Text(
            "Lalito 4 💜\nUsa el menú para navegar", // ✅ Cambié el texto
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}