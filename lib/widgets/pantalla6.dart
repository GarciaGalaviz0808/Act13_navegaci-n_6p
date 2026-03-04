import 'package:flutter/material.dart';

class Pantalla6 extends StatelessWidget {
  const Pantalla6({super.key});

  @override
  Widget build(BuildContext context) {
    // LISTA DE IMÁGENES PARA ÓLEO
    final List<String> fotosOleo = [
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/oleo1.jpg',
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/oleo3.PNG',
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/oleo4.PNG',
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/oleo5.PNG',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFD7CCC8),
      body: Column(
        children: [
          _buildHeaderCompleto(context),
          Container(
            width: double.infinity,
            color: const Color(0xFFBCAAA4), 
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: const Center(
              child: Text("Óleo", style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, 
                crossAxisSpacing: 12, 
                mainAxisSpacing: 12, 
                childAspectRatio: 0.8,
              ),
              itemCount: fotosOleo.length,
              itemBuilder: (context, index) {
                return _productCardOleo("Óleo Prof. ${index + 1}", fotosOleo[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCompleto(BuildContext context) {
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
                    icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                    onPressed: () => Navigator.pushNamed(context, '/menu'),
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

  Widget _productCardOleo(String name, String url) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, 
        border: Border.all(color: const Color(0xFF3E2723), width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(url, fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.format_paint, size: 45, color: Color(0xFF8D6E63))),
            ),
          ),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(bottom: 8, left: 4, right: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _miniBtn("Más", Icons.visibility, const Color(0xFF8D6E63)),
                _miniBtn("Agregar", Icons.add_shopping_cart, const Color(0xFF3E2723)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _miniBtn(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
          const SizedBox(width: 3),
          Icon(icon, color: Colors.white, size: 12),
        ],
      ),
    );
  }
}