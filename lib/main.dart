// ============================================================
// EJEMPLO 1 — Contador Mejorado
// Tiempo estimado: 15 minutos
// Temas: StatefulWidget, setState, AppBar, FloatingActionButton,
//        Column, Text, Theme, colores personalizados
// ============================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  // Incrementa el contador
  void _increment() {
    setState(() {
      _counter++;
    });
  }

  // Decrementa el contador (no baja de 0)
  void _decrement() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  // Reinicia el contador
  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  // Cambia el color del número según el valor
  Color get _counterColor {
    if (_counter == 0) return Colors.grey;
    if (_counter < 5) return Colors.orange;
    if (_counter < 10) return Colors.green;
    return Colors.indigo;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar ──────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Mi Contador'),
        centerTitle: true,
        actions: [
          // Botón reiniciar en la AppBar
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reiniciar',
            onPressed: _reset,
          ),
        ],
      ),

      // ── Cuerpo principal ────────────────────────────────
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Texto descriptivo
            const Text(
              'Presiona del botón:',
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Número grande con color dinámico
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
                color: _counterColor,
              ),
            ),

            const SizedBox(height: 40),

            // Fila de botones: restar y sumar
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Botón restar
                FloatingActionButton(
                  heroTag: 'btn_decrement',
                  onPressed: _decrement,
                  backgroundColor: Colors.red.shade300,
                  child: const Icon(Icons.remove),
                ),

                const SizedBox(width: 40),

                // Botón sumar (más grande)
                FloatingActionButton.large(
                  heroTag: 'btn_increment',
                  onPressed: _increment,
                  backgroundColor: Colors.indigo,
                  child: const Icon(Icons.add, size: 36),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Texto de ayuda
            Text(
              _counter == 0
                  ? 'Presiona + para comenzar'
                  : _counter >= 10
                  ? '¡Llegaste a 10 o más! 🎉'
                  : 'Llevas $_counter presiones',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
