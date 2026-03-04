import 'package:flutter/material.dart';

class Pantalla4 extends StatelessWidget {
  const Pantalla4({super.key});

  @override
  Widget build(BuildContext context) {
    // LISTA DE IMÁGENES: Cambia los links entre comillas por los tuyos
    final List<String> listaImagenes = [
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/%C3%B3leo2.png', // Imagen 1
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/pinceles.jpg', // Imagen 2
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/paleta.PNG', // Imagen 3
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/lienzo.PNG', // Imagen 4
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/caballete.PNG', // Imagen 5
      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/oleo6.PNG', // Imagen 6
    ];

    final List<String> nombres = ["Set de óleo y caballete  522 ", "Pinceles profesionales 111", "Paleta para mezclar pintura 367", "Lienzo 50x30 139", "Caballete de madera de abeto 481", "Set de óleos 456"];

    return Scaffold(
      backgroundColor: const Color(0xFFD7CCC8),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  const Text("Bienvenido a ArtStore", 
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
                  const Text("Todo lo que necesites, aquí lo tenemos", 
                    style: TextStyle(fontSize: 14, color: Color(0xFF5D4037))),
                  const SizedBox(height: 10),
                  _buildProductGrid(listaImagenes, nombres),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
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
            const Text("ArtStore", 
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid(List<String> imagenes, List<String> nombres) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 12, 
        mainAxisSpacing: 12, 
        childAspectRatio: 0.8,
      ),
      itemCount: imagenes.length,
      itemBuilder: (context, index) {
        return _productCard(nombres[index], imagenes[index]);
      },
    );
  }

  Widget _productCard(String name, String url) {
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
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 50, color: Colors.grey)),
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