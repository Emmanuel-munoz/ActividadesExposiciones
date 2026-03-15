import 'package:flutter/material.dart';
import 'pagina2.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<Pagina1> createState() => _Pagina1State();
}

class _Pagina1State extends State<Pagina1> {

  double tamano = 1;

  void animar() {
    setState(() {
      tamano = tamano == 1 ? 1.3 : 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Página 1")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            AnimatedScale(
              scale: tamano,
              duration: const Duration(milliseconds: 300),
              child: ElevatedButton(
                onPressed: animar,
                child: const Text("Animación Agrandar y Achicar"),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Pagina2()),
                );
              },
              child: const Text("Ir a Página 2"),
            )
          ],
        ),
      ),
    );
  }
}