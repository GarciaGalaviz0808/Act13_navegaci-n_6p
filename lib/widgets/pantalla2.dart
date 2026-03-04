import 'package:flutter/material.dart';

class Pantalla2 extends StatefulWidget {
  const Pantalla2({super.key});

  @override
  State<Pantalla2> createState() => _Pantalla2State();
}

class _Pantalla2State extends State<Pantalla2> {
  // Colores para la paleta de arte
  final Color colorFondo = const Color(0xFFEFEBE9);      // Marrón claro
  final Color colorPrincipal = const Color(0xFF5D4037);   // Marrón oscuro
  final Color colorAcento = const Color(0xFF8D6E63);       // Marrón medio

  bool _isObscured = true; // Para el campo de contraseña

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Logo alineado a la izquierda
              Align(
                alignment: Alignment.centerLeft,
                child: Image.network('https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/logo%20(1).png', height: 70),
              ),
              const SizedBox(height: 60),
              // Título de la sección
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.brush, color: colorPrincipal, size: 30), // Icono de brocha
                  const SizedBox(width: 10),
                  Text('Iniciar Sesión', style: TextStyle(fontSize: 32, color: colorPrincipal, fontFamily: 'serif')),
                ],
              ),
              const SizedBox(height: 40),
              // Campos de entrada
              _buildLabel(Icons.person_outline, "Nombre de usuario"),
              const SizedBox(height: 10),
              _buildInput(),
              const SizedBox(height: 20),
              _buildLabel(Icons.lock_outline, "Contraseña"),
              const SizedBox(height: 10),
              _buildInput(
                isPassword: true, 
                obscure: _isObscured, 
                onToggle: () => setState(() => _isObscured = !_isObscured),
              ),
              const SizedBox(height: 50),
              
              // Botones con estilo artístico
              // CORRECCIÓN AQUÍ: Redirige a la Pantalla 4 (Home)
              _buildButton("Iniciar Sesión", () => Navigator.pushReplacementNamed(context, '/home')),
              const SizedBox(height: 30),
              Text('¿No tienes cuenta?', style: TextStyle(color: colorPrincipal.withAlpha(180))),
              const SizedBox(height: 10),
              _buildButton("Regístrate", () => Navigator.pushNamed(context, '/register'), isSmall: true),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para las etiquetas de los campos
  Widget _buildLabel(IconData icon, String text) => Row(children: [
    Icon(icon, color: colorPrincipal, size: 22),
    const SizedBox(width: 8),
    Text(text, style: TextStyle(color: colorPrincipal, fontSize: 17, fontFamily: 'serif')),
  ]);

  // Widget para los campos de texto
  Widget _buildInput({bool isPassword = false, bool obscure = false, VoidCallback? onToggle}) => TextField(
    obscureText: obscure,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.white.withAlpha(75),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: BorderSide(color: colorPrincipal)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: BorderSide(color: colorPrincipal, width: 2)),
      suffixIcon: isPassword
        ? IconButton(icon: Icon(obscure ? Icons.visibility : Icons.visibility_off, color: colorPrincipal), onPressed: onToggle)
        : null,
    ),
  );

  // Widget para los botones principales y secundarios
  Widget _buildButton(String text, VoidCallback onPressed, {bool isSmall = false}) => ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: colorAcento, foregroundColor: Colors.white, elevation: 8,
      minimumSize: Size(isSmall ? 160 : double.infinity, 55), shape: const StadiumBorder(),
    ),
    child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  );
}
