// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController dataController = TextEditingController();
  String? savedData;

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('data', dataController.text);

    if (mounted) {
      setState(() {
        savedData = dataController.text;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Dato guardado: $savedData")));

      // Limpia el campo de texto despues de guardar para permitir ingresar un nuevo dato
      dataController.clear();
    }
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        savedData = prefs.getString('data');
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text("Menú")),
            ListTile(
              title: const Text("Cerrar sesión"),
              onTap: () async {
                final currentContext =
                    context; // guardamos el contexto antes del await
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('username');
                if (mounted) {
                  Navigator.pushReplacement(
                    currentContext,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                }
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: dataController,
              decoration: const InputDecoration(labelText: "Dato"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: saveData, child: const Text("Guardar")),
            const SizedBox(height: 20),
            Text("Dato guardado: ${savedData ?? 'Ninguno'}"),
          ],
        ),
      ),
    );
  }
}
