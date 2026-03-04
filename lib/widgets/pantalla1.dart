import 'package:flutter/material.dart';
import 'dart:async';

class Pantalla1 extends StatefulWidget {
  const Pantalla1({super.key});

  @override
  State<Pantalla1> createState() => _Pantalla1State();
}

class _Pantalla1State extends State<Pantalla1> {
  // Personaliza los colores aquí
  final Color colorFondo = const Color(0xFFEFEBE9); // Un marrón muy claro, casi beige
  final Color colorPrincipal = const Color(0xFF5D4037); // Marrón oscuro para texto y elementos importantes

  @override
  void initState() {
    super.initState();
    // Navega a la pantalla de login después de 10 segundos
    Timer(const Duration(seconds: 10), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Nombre y grupo con estilo de "arte"
            const Text('Melanie Garcia', 
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4E342E), fontFamily: 'serif')
            ),
            const Text('6° I', 
              style: TextStyle(fontSize: 18, color: Color(0xFF4E342E), fontFamily: 'serif', letterSpacing: 2)
            ),
            const SizedBox(height: 40),

            // Logo de la tienda de arte
            Image.network(
              'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/logo%20(1).png', // Reemplaza con una URL de logo real
              height: 180, // Tamaño ajustado para el logo
            ),
            const SizedBox(height: 50),

            // Indicador de progreso con color personalizado
            CircularProgressIndicator(color: colorPrincipal),
          ],
        ),
      ),
    );
  }
}
