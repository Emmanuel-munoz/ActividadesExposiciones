import 'package:flutter/material.dart';
import 'mascota.dart';
import 'detalle.dart';

class Catalogo extends StatelessWidget {
  const Catalogo({super.key});

  @override
  Widget build(BuildContext context) {

    Mascota mascota = Mascota("Firulais", "Perro");

    return Scaffold(
      appBar: AppBar(title: const Text("Catalogo")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              child: const Text("Ver Mascota"),

              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Detalle(mascota),
                  ),
                );

              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Ir a Perfil"),

              onPressed: () {

                Navigator.pushNamed(
                  context,
                  '/profile',
                  arguments: "Emmanuel",
                );

              },
            ),

          ],
        ),
      ),
    );
  }
}