import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  // Paleta de colores artísticos
  static const Color colorFondo = Color(0xFFEFEBE9);      // Marrón claro
  static const Color colorPrincipal = Color(0xFF5D4037);   // Marrón oscuro
  static const Color colorAcento = Color(0xFF8D6E63);       // Marrón medio

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          children: [
            const SizedBox(height: 50),
            Align(alignment: Alignment.centerLeft, child: Image.network('https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/logo%20(1).png', height: 70)),
            const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit, color: colorPrincipal, size: 28), // Icono de lápiz
                 const SizedBox(width: 10),
                  Text('Registro', style: TextStyle(fontSize: 32, color: colorPrincipal, fontFamily: 'serif')),
                ],
              ),
            const SizedBox(height: 30),
            _buildLabel(Icons.email_outlined, "Correo Electrónico"),
            const SizedBox(height: 8),
            _buildInput(),
            const SizedBox(height: 15),
            _buildLabel(Icons.person_outline, "Nombre de Usuario"),
            const SizedBox(height: 8),
            _buildInput(),
            const SizedBox(height: 15),
            _buildLabel(Icons.lock_outline, "Contraseña"),
            const SizedBox(height: 8),
            _buildInput(isPassword: true),
            const SizedBox(height: 15),
            _buildLabel(Icons.lock_person_outlined, "Confirmar Contraseña"),
            const SizedBox(height: 8),
            _buildInput(isPassword: true),
            const SizedBox(height: 40),
            _buildButton("Crear Cuenta", () {
              // Lógica de registro aquí
              // Navegar a la pantalla de inicio después del registro
              Navigator.pushReplacementNamed(context, '/home');
            }),
            const SizedBox(height: 20),
            Text('¿Ya tienes cuenta?', style: TextStyle(color: colorPrincipal.withAlpha(180))),
            const SizedBox(height: 10),
            // Botón para ir a la pantalla de login
            _buildButton("Inicia Sesión", () => Navigator.pop(context), isSmall: true),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(IconData icon, String text) => Row(children: [
    Icon(icon, color: colorPrincipal, size: 20),
    const SizedBox(width: 8),
    Text(text, style: TextStyle(color: colorPrincipal, fontSize: 16, fontFamily: 'serif')),
  ]);

  Widget _buildInput({bool isPassword = false}) => TextField(
    obscureText: isPassword,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.white.withAlpha(75),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: const BorderSide(color: colorPrincipal)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: const BorderSide(color: colorPrincipal, width: 2)),
    ),
  );

  Widget _buildButton(String text, VoidCallback onPressed, {bool isSmall = false}) => ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: colorAcento, foregroundColor: Colors.white, elevation: 8,
      minimumSize: Size(isSmall ? 180 : double.infinity, 55),
      shape: const StadiumBorder(),
    ),
    child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  );
}
