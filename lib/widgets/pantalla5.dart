import 'package:flutter/material.dart';

class Pantalla5 extends StatelessWidget {
  const Pantalla5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD7CCC8), // Fondo claro igual que la pag 4
      body: Column(
        children: [
          // REPETIMOS EL HEADER (Logo y nombre) para que el menú quede DEBAJO
          _buildHeaderMenu(context),
         
          // EL MENÚ CAFÉ (Ocupa el resto de la pantalla según tu imagen)
          Expanded(
            child: Container(
              color: const Color(0xFF3E2723), // Café oscuro del menú
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                children: [
                  _menuItem("Inicio", () => Navigator.pushReplacementNamed(context, '/home')),
                  _menuItem("Comprar Por Producto ▲", () {}),
                  _subItem("Óleo", () => Navigator.pushNamed(context, '/oleo')),
                  _subItem("Dibujo", () {}),
                  _subItem("Acrílico", () {}),
                  _subItem("Pasteles", () {}),
                  _menuItem("Comprar Por marca ∨", () {}),
                  _menuItem("Atención al cliente ∨", () {}),
                ],
              ),
            ),
          ),
          // Espacio inferior opcional para que se vea el fondo como en tu foto
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildHeaderMenu(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/header.PNG'),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Image.network('https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/logo%20(1).png', height: 40),
                  const Spacer(),
                  const Icon(Icons.person, color: Colors.white, size: 22),
                  const SizedBox(width: 15),
                  const Icon(Icons.search, color: Colors.white, size: 22),
                  const SizedBox(width: 15),
                  const Icon(Icons.shopping_cart, color: Colors.white, size: 22),
                  const SizedBox(width: 10),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white, size: 28), // Icono cerrar
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Text("ArtStore", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(String title, VoidCallback onTap) => ListTile(
    title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18)),
    onTap: onTap,
  );

  Widget _subItem(String title, VoidCallback onTap) => ListTile(
    contentPadding: const EdgeInsets.only(left: 30),
    title: Text(title, style: const TextStyle(color: Colors.white70, fontSize: 16)),
    trailing: const Icon(Icons.chevron_right, color: Colors.white70, size: 20),
    onTap: onTap,
  );
}
