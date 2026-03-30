import 'package:flutter/material.dart';
import 'dart:async'; 
import 'dart:math';  

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Ejercicios Flutter',
      home: MyHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {

  int contadorSegundos = 0; 
  Color colorFondo = Colors.white; 
  int numeroAleatorio = 0; 

  Timer? timer;

  @override
  void initState() {
    super.initState();
   
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        contadorSegundos++;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel(); 
    super.dispose();
  }


  void cambiarColor() {
    final random = Random();
    setState(() {
    
      colorFondo = Colors.primaries[random.nextInt(Colors.primaries.length)];
    });
  }


  void generarNumero() {
    final random = Random();
    setState(() {
      numeroAleatorio = random.nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        title: const Text('Taller número 1 - Flutter'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- UI Ejercicio 1 ---
            Text(
              "Contador: $contadorSegundos", 
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),

            // --- UI Ejercicio 8 ---
            Text(
              "Número Aleatorio: $numeroAleatorio",
              style: const TextStyle(fontSize: 24),
            ),
            ElevatedButton(
              onPressed: generarNumero,
              child: const Text('Generar Número'),
            ),
            const SizedBox(height: 40),

            // --- UI Ejercicio 3 ---
            ElevatedButton(
              onPressed: cambiarColor,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
                foregroundColor: Colors.white,
              ),
              child: const Text('Cambiar Color de Fondo'),
            ),
          ],
        ),
      ),
    );
  }
}