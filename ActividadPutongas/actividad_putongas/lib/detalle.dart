import 'package:flutter/material.dart';
import 'mascota.dart';

class Detalle extends StatelessWidget {

  final Mascota mascota;

  const Detalle(this.mascota, {super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Detalle Mascota")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("Nombre: ${mascota.nombre}"),
            Text("Tipo: ${mascota.tipo}")

          ],
        ),
      ),
    );
  }
}