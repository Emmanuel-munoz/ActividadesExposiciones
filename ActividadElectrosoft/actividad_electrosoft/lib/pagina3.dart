import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget {
  const Pagina3({super.key});

  @override
  State<Pagina3> createState() => _Pagina3State();
}

class _Pagina3State extends State<Pagina3> {

  double posicion = 0;

  void animar() {
    setState(() {
      posicion = posicion == 0 ? 100 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Página 3")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              margin: EdgeInsets.only(left: posicion),
              child: ElevatedButton(
                onPressed: animar,
                child: const Text("Animación de movimiento"),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Volver"),
            )
          ],
        ),
      ),
    );
  }
}